(() => {
  const el = id => document.getElementById(id);
  const stops = [1.4, 2, 2.8, 4, 5.6, 8, 11, 16, 22, 32];
  const maxDistance = 100000;
  const initial = { f: 50, N: 5.6, i: 50 * 3000 / (3000 - 50), width: 24, limit: 30 };
  const state = { ...initial };

  // All lengths in mm, except the user-facing blur limit in micrometres.
  function optics({ f, N, i, width, limit }) {
    const extension = i - f;
    const tolerance = N * limit / 1000;
    const height = width * 3 / 4;
    const angle = size => 2 * Math.atan(size / (2 * i)) * 180 / Math.PI;
    const o = f * i / extension;
    const m = extension / f;
    const near = f * i / (extension + tolerance);
    const far = extension - tolerance <= 1e-12 ? Infinity : f * i / (extension - tolerance);
    return {
      o, near, far, depth: far - near, m, diameter: f / N, height,
      horizontal: angle(width), vertical: angle(height),
      fieldWidth: width / m, fieldHeight: height / m,
      blur: d => 1000 * Math.abs(extension - f * i / d) / N
    };
  }

  // Round the display only. The lens equation is sensitive to small changes in i − f.
  const decimal = new Intl.NumberFormat('en-US', {
    minimumFractionDigits: 1, maximumFractionDigits: 1
  }).format;
  const microns = mm => decimal(mm * 1000) + ' µm';
  const millimetres = mm => decimal(mm) + ' mm';
  function length(mm) {
    if (!Number.isFinite(mm)) return '∞';
    if (mm > 0 && mm < 1) return microns(mm);
    if (mm < 10000) return millimetres(mm);
    if (mm >= 1e7) return decimal(mm / 1e6) + ' km';
    return decimal(mm / 1000) + ' m';
  }

  const settings = [
    ['f', 'Focal length <i>f</i>', 'mm', 3, 200, 0.01],
    ['N', 'F-number <i>N</i>', '', stops[0], stops.at(-1), 1],
    ['i', 'Lens to sensor <i>i</i>', 'mm', 0, 0, 1],
    ['width', 'Sensor width', 'mm', 3.6, 32, 0.01],
    ['limit', 'Blur limit <i>c</i>', 'µm', 1, 50, 0.1]
  ];

  // A logarithmic scale gives fine control when i is only a few µm beyond f.
  const extensionMin = f => f * f / (maxDistance - f);
  function sliderValue(key, position) {
    if (key === 'N') return stops[position];
    if (key !== 'i') return position;
    const min = extensionMin(state.f);
    return state.f + min * (state.f / min) ** (position / 1000);
  }

  function sliderPosition(key, value) {
    if (key === 'N') {
      return stops.reduce((best, n, index) =>
        Math.abs(n - value) < Math.abs(stops[best] - value) ? index : best, 0);
    }
    if (key !== 'i') return value;
    const min = extensionMin(state.f);
    return 1000 * Math.log((value - state.f) / min) / Math.log(state.f / min);
  }

  function setParameter(key, value) {
    if (key === 'f') {
      // Refocus on the same plane when zooming, up to 1:1 magnification.
      const distance = Math.max(2 * value, optics(state).o);
      state.i = value * distance / (distance - value);
    }
    state[key] = value;
    update();
  }

  function showSetting(key, input, editing) {
    // With a short lens the rounded display can fall below the true minimum.
    // Restore the precise bounds and value together when editing.
    const format = editing ? x => Number(x.toFixed(8)) : decimal;
    if (key === 'i') {
      input.min = format(state.f + extensionMin(state.f));
      input.max = format(2 * state.f);
    }
    input.value = format(state[key]);
  }

  for (const [key, label, unit, min, max, step] of settings) {
    const id = 'setting-' + key;
    const low = key === 'N' ? 0 : min;
    const high = key === 'N' ? stops.length - 1 : key === 'i' ? 1000 : max;
    el('lens-controls').insertAdjacentHTML('beforeend', `
      <div class="lens-setting">
        <label id="${id}-label" for="${id}">${label}</label>
        <span>${key === 'N' ? 'f/' : ''}<input id="${id}" type="number" required
          min="${min}" max="${max}" step="any" aria-describedby="${id}-unit" inputmode="decimal">
          <span id="${id}-unit">${unit}</span></span>
      </div>
      <input type="range" id="${id}-slider" min="${low}" max="${high}" step="${step}"
        aria-labelledby="${id}-label">`);
    const number = el(id);
    const slider = el(id + '-slider');
    slider.addEventListener('input', () => setParameter(key, sliderValue(key, slider.valueAsNumber)));
    number.addEventListener('focus', () => showSetting(key, number, true));
    number.addEventListener('input', () => {
      if (number.validity.valid) {
        setParameter(key, number.valueAsNumber);
      } else {
        el('lens-error').textContent = `Enter a value between ${number.min} and ${number.max} ${unit}.`;
      }
    });
    number.addEventListener('blur', () => update());
    number.addEventListener('keydown', event => {
      if (event.key === 'Enter' && number.reportValidity()) number.blur();
    });
  }

  function update() {
    const data = optics(state);
    el('lens-error').textContent = '';
    for (const [key, , unit] of settings) {
      const input = el('setting-' + key);
      const slider = el('setting-' + key + '-slider');
      const value = decimal(state[key]);
      if (document.activeElement !== input) showSetting(key, input, false);
      slider.value = sliderPosition(key, state[key]);
      slider.setAttribute('aria-valuetext', key === 'N' ? 'f/' + value : value + ' ' + unit);
    }
    el('sensor-offset').textContent = decimal(state.i) === decimal(state.f)
      ? `i − f = ${microns(state.i - state.f)}. ` : '';
    el('working-distance').textContent = length(data.o);
    el('aperture').textContent = length(data.diameter);
    el('magnification').textContent = '1:' + decimal(1 / data.m);
    // Use smaller units when both limits would otherwise look identical.
    const limitLength = data.depth < 0.1 ? microns : data.depth < 100 ? millimetres : length;
    el('near').textContent = limitLength(data.near);
    el('far').textContent = limitLength(data.far);
    el('depth').textContent = length(data.depth);
    el('sensor-size').textContent = `${decimal(state.width)} × ${decimal(data.height)} mm`;
    el('angles').textContent = `${decimal(data.horizontal)}° × ${decimal(data.vertical)}°`;
    const field = data.fieldWidth >= 10000
      ? `${decimal(data.fieldWidth / 1000)} × ${decimal(data.fieldHeight / 1000)} m`
      : `${decimal(data.fieldWidth)} × ${decimal(data.fieldHeight)} mm`;
    el('coverage').textContent = field;
    el('group-stop').value = sliderPosition('N', state.N);
    el('stop-value').textContent = 'f/' + decimal(state.N);
    el('group-stop').setAttribute('aria-valuetext', el('stop-value').textContent);
    el('blur-key').textContent = decimal(state.limit) + ' µm limit';
    drawField(data);
    drawBlur(data);
  }

  // The slide artwork uses an optical axis pointing from left to right.
  const text = (x, y, label, anchor = 'middle', style = '') =>
    `<text x="${x}" y="${y}" text-anchor="${anchor}" ${style}>${label}</text>`;
  const line = (d, color, width = 1, style = '') =>
    `<path d="${d}" fill="none" stroke="${color}" stroke-width="${width}" ${style}/>`;
  const spot = (x, y, radius, fill, style = '') =>
    `<circle cx="${x}" cy="${y}" r="${radius}" fill="${fill}" ${style}/>`;
  const ray = 'var(--ray)', guide = 'var(--guide)', sensor = 'var(--sensor)';
  const shade = 'color-mix(in srgb, var(--ray) 10%, transparent)';
  const dashed = 'stroke-dasharray="4 4"';
  const arrows = 'marker-start="url(#dimension-arrow)" marker-end="url(#dimension-arrow)"';

  function drawField(data) {
    const svg = el('field-diagram');
    const w = svg.clientWidth;
    const small = w < 520;
    const x = small ? 32 : 65;
    const end = w - x;
    // Compress the long object side and exaggerate small field angles.
    const lens = x + (end - x) * (0.7 - 0.17 * Math.sqrt(data.m));
    const iris = lens - (small ? 18 : 22);
    const halfField = 10 + 66 * Math.atan(state.width * 4 / state.i) / (Math.PI / 2);
    const halfSensor = halfField * (end - lens) / (lens - x);
    const slope = halfField / (lens - x);
    // The blades are offset for legibility. Keep both chief rays inside
    // their tips even for a small aperture and a wide field.
    const clearance = (lens - iris) * slope;
    const opening = clearance + ((small ? 35 : 45) - clearance) * 1.4 / state.N;
    const angle = Math.atan(slope);
    const arc = Math.min(92, (lens - x) * 0.54);
    const ax = lens - arc * Math.cos(angle), ay = arc * Math.sin(angle);
    const gate = `M-4 -51H4V${-opening-4}L0 ${-opening}L-4 ${-opening-4}Z`;
    const rays = `M${x} ${-halfField}L${lens} 0L${end} ${halfSensor}
                  M${x} ${halfField}L${lens} 0L${end} ${-halfSensor}`;
    const heading = 'font-weight="500"';
    svg.setAttribute('viewBox', `0 0 ${w} 218`);
    svg.setAttribute('height', 218);
    svg.setAttribute('aria-label', `Light from a field ${length(data.fieldWidth)} wide passes through the lens onto a ${decimal(state.width)} by ${decimal(data.height)} mm sensor. The aperture diameter is ${length(data.diameter)}.`);
    el('field-drawing').innerHTML = `
      <g font-size="${small ? 12 : 15}" transform="translate(0 105)">
        ${text(x, -86, small ? 'Field' : 'Field of view', 'middle', heading)}
        ${text(lens + (small ? -8 : 0), -86, small ? 'Lens' : 'Thin lens', 'middle', heading)}
        ${text(end, -86, 'Sensor', 'middle', heading)}
        ${small ? '' : text(iris - 48, -61, 'Aperture', 'end') +
          line(`M${iris-42} -66H${iris}V-54`, guide)}
        <path d="M${x} ${-halfField}L${end} ${halfSensor}V${-halfSensor}L${x} ${halfField}Z" fill="${shade}"/>
        ${line(`M${x} 0H${end}`, 'var(--rule)', 1.2, dashed)}
        ${line(`M${x} -74V74`, 'var(--rule)', 5)}
        ${line(`M${x} ${-halfField}V${halfField}`, 'var(--teal)', 6)}
        <use href="#glass-lens" transform="translate(${lens} 0) scale(${small ? .24 : .32})"/>
        <g transform="translate(${iris} 0)" fill="var(--blade)">
          <path d="${gate}"/><path d="${gate}" transform="scale(1 -1)"/>
        </g>
        ${line(`M${end} -64V64`, 'var(--rule)', 5)}
        ${line(`M${end} ${-halfSensor}V${halfSensor}`, sensor, 6)}
        ${line(rays, ray, 2)}
        ${[-1, 1].map(sign => `
          ${spot(x, sign * halfField, 3, ray)}
          ${spot(end, sign * halfSensor, 3, ray)}
          <path d="M-5 -3L5 0L-5 3Z" transform="translate(${(lens+x)/2} ${sign*halfField/2}) rotate(${-sign * angle * 180 / Math.PI})" fill="${ray}"/>`).join('')}
        ${spot(lens, 0, 3, sensor)}
        ${line(`M${ax} ${-ay}A${arc} ${arc} 0 0 0 ${ax} ${ay}`, ray, 1.6)}
        ${line(`M${x} 74V86M${lens} 65V86M${end} 67V86`, guide)}
        ${line(`M${x+1} 81H${lens-2}M${lens+2} 81H${end-1}`, guide, 1.1, arrows)}
        ${text((x+lens)/2, 103, 'o = ' + length(data.o))}
        ${text((lens+end)/2, 103, small ? 'i' : 'i = ' + millimetres(state.i))}
      </g>`;
  }

  // A magnified side view of the same sensor for three subjects. Scale the
  // entire group together so that every spot can be compared to the same c.
  function drawBlur(data) {
    const svg = el('group-beams');
    const w = svg.clientWidth;
    const slim = w < 510;
    const gap = data.o * el('row-spacing').valueAsNumber / 60;
    const rows = [data.o - gap, data.o, data.o + gap];
    const blurs = rows.map(data.blur);
    const scale = (slim ? 25 : 34) / Math.max(2 * state.limit, ...blurs);
    const start = slim ? 78 : w * .24;
    const center = w - (slim ? 44 : Math.max(145, w * .2));
    const end = center - (slim ? 46 : w * .14);
    const sensorX = (start + end) / 2;
    const rayScale = 18 / Math.max(2 * state.limit, ...blurs);
    const step = slim ? 94 : 86;
    const height = 30 + step * 3;
    svg.setAttribute('viewBox', `0 0 ${w} ${height}`);
    svg.setAttribute('height', height);
    let diagram = `<g font-size="${slim ? 12 : 15}">
      <g font-weight="500">
        ${text(1, 18, 'Row', 'start')}
        ${text(sensorX, 18, slim ? 'Side view' : 'Light near the sensor')}
        ${text(center, 18, slim ? 'Spot' : 'Spot on sensor')}
      </g>
      ${line(`M${sensorX} 29V${height-4}`, sensor, 3)}`;
    const descriptions = [];
    const halfCone = 22;
    rows.forEach((d, j) => {
      const y = 28 + step * (j + 0.5);
      const name = ['Front', 'Middle', 'Back'][j];
      const blur = blurs[j];
      const label = d !== data.o && blur < 0.05 ? '<0.1 µm' : decimal(blur) + ' µm';
      const distance = gap < 100 ? length(d) : decimal(d / 1000) + ' m';
      const h = blur * rayScale;
      // In the zoomed view, both marginal rays have the same slope in
      // each row. Extend the front rays past the sensor with dashes.
      const signed = j === 0 ? h : -h;
      const cross = sensorX + signed * (sensorX - start) / halfCone;
      const a = `${start} ${y-halfCone-signed}`, b = `${start} ${y+halfCone+signed}`;
      const top = `${sensorX} ${y-signed}`, bottom = `${sensorX} ${y+signed}`;
      const c = `${cross} ${y}`;
      const sy = slim ? y - 8 : y;
      diagram += `
        ${text(1, y-4, name, 'start', 'font-weight="500"')}
        ${text(1, y+15, distance, 'start')}
        ${line(`M${start} ${y}H${end}`, 'var(--rule)', 1, dashed)}
        <path d="M${a}L${top}L${bottom}L${b}Z" fill="${shade}"/>
        ${line(`M${a}L${top}M${b}L${bottom}`, ray, 1.9)}
        ${signed > 0 ? line(`M${top}L${c}L${bottom}`, ray, 1.5, dashed) : ''}
        ${h > 0 ? line(`M${top}L${bottom}`, ray, 5) : ''}
        ${spot(cross, y, 4.3, ray, 'stroke="var(--paper)" stroke-width="1.1"')}
        ${spot(center, sy, Math.max(1.6, scale * blur), 'color-mix(in srgb, var(--ray) 75%, var(--paper))')}
        ${spot(center, sy, scale * state.limit, 'none', 'stroke="var(--ink)" stroke-width="1.4" stroke-dasharray="3 3"')}
        ${text(slim ? center : w-1, slim ? y+32 : y+5, label, slim ? 'middle' : 'end')}`;
      descriptions.push(`${name} row at ${length(d)}, blur ${label}`);
    });
    svg.innerHTML = diagram + '</g>';
    svg.setAttribute('aria-label', descriptions.join('. '));
    el('spacing-value').textContent = length(gap);
    el('row-spacing').setAttribute('aria-valuetext', el('spacing-value').textContent);
    const count = blurs.filter(blur => blur <= state.limit + 1e-9).length;
    el('group-status').textContent = [
      '', 'Only the middle row is within the blur limit.',
      'The middle and back rows are within the blur limit.',
      'All three rows are within the blur limit.'
    ][count];
  }

  el('group-stop').max = stops.length - 1;
  el('group-stop').addEventListener('input', event => setParameter('N', stops[event.target.valueAsNumber]));
  el('row-spacing').addEventListener('input', () => drawBlur(optics(state)));
  el('reset-lens').addEventListener('click', () => {
    Object.assign(state, initial);
    el('row-spacing').value = 10;
    update();
  });
  el('thin-lens').hidden = false;
  el('blur-circle').hidden = false;
  update();
  const observer = new ResizeObserver(() => {
    const data = optics(state);
    drawField(data);
    drawBlur(data);
  });
  observer.observe(el('thin-lens'));
  observer.observe(el('blur-circle'));
})();
