Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349467;
	b=wsQm4nN+LeyXVAhBO68g5cgdbPo6fPlhyiFsxfj6GLsbdnkEOh8HSSfryqbBcyBrlgbJ
	 ZXu7hztVGIpt497fUyRusTw9JfkeGOQ0+BLe/TzKooVIJu9TChgDjphKfZpdugEjK+jdL
	 InczMC9tRsxrXzIJ1bBEygPKTUT1WyDIFDnMm2q2i0sfJkbyS09drQ6plhXxB/+iqVYlD
	 CPgrOQpdzcLPGKuht/AJGhX6hub7KxP5fVQOfidWFU02stfbj36ikKyh0QFJouacXN+om
	 wNmlonLHnZNcMNumdO+kn53N5xJ1R9r4sT/R8EHT8cxPlyTCTOcec/XFW/UtEAN6keg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ZOaqTCQfBkNE/aSMriMIxlw6Dv1tKlKkUgSVZHna37E=;
	b=cEQ29/jBQG7HiPvwZTghvjs1s4viIRF7ovdHykmfoF/1hnPoyvqOKzCFpS4B0NOoC4c0
	 j+M6NM+7G4LDwyEL6RDeBfIOxU2sUYyb8pkUEeQmLBsiOq0vkOa/2qn15NKaKiPn+HnIt
	 9VcJUuaLObqpGsKMrbweuZ1NVn71RAaMlLZWKPmLgmYhWb7T+vGSi4w1D1fV3vFjuhZE5
	 I00wKd3gCsyTaRspr3QS+PiZRkgcLf1x/JXXCO1XccyKl326/KseRG4rwWG1lESWuHP4H
	 daZ/k5WTPm+jpoOjZvTVzW15i3IAhXSPb7ePoPntFqNPsmMIIqQB2aSyRYS/87QjCgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xUVb8JXa;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB31D606A31F
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 15:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB31D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xUVb8JXa
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5198302d38so157936866b.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 07:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349465; x=1797954265; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZOaqTCQfBkNE/aSMriMIxlw6Dv1tKlKkUgSVZHna37E=;
        b=xUVb8JXa88yEFRGs5KIlPPV7bqEcW2JsmKvNhyd9eLEXDOtdiyoIy3stpoT5Lgm3s8
         HqUMgAnPYdrJ4UOfL3+A/s6AXj5ovtxFG3WPE/ryyuosjLQ2PboItuBe/umkKaB/6uRM
         CAHPb+WVXgUmGausmBZZa3SqLfPo7MiL1npg4dYu2m/hVlvT7Xmo9IVnoeEWd6K2NJJN
         A0dDFdkuUp2NA4kRrXBd5liYWAmb9oyn0vFpvWJiMS10CHb3YgQq6YrU8HuNyB7lQCwR
         ujTbj/mttSwHf6kp92pC//O714PNQ+fnkQ/V3uFB/07skvXyJIHTdvWKwPCv7M3FxIfo
         hhxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349465; x=1797954265;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZOaqTCQfBkNE/aSMriMIxlw6Dv1tKlKkUgSVZHna37E=;
        b=j9yU1ULrkvYZPNeAZGXLjIXVZaCmoFvmhJjAF1jcUbxc2DESVwAbMWfAWMPvGOgdfX
         sMhyRDkR6K0uqeQ692izw5wwz77ts+X66CsL7aoTQHC4YYxm1RgYri7hQRyz6alY8joz
         OIXlv/RuUgLqSPBSzFccdNk6C+6Ak55iXDK/Fx+hj9926+7CJ3Jh9hACFTzMmlYp+CPs
         4CMjG8fPrcpXbmJL1LCTLFhDE5VmfRknutL7HazXpMriDnjZ4iayuKzPisuIpCKW5mn0
         e7tRQBGpk4OdYq6/gdEPaVeelq0DqPKYD6+enYzrRuyoqiqaw5DNGjWdewF72nUDQxJw
         VVYA==
X-Forwarded-Encrypted: i=1; AL+hErHm6QfdpZF2lAalxRVCCCPyuBPuThgYCb3Z3PrfLEbCIA+qEVPO0xwLBdX2gN6hFhGSBkfq8AXGgdj+9rXbl5dEMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEfzIYu41imLt50SpmjNoPltwEkn2QoG/qxLb1/Z3eNs7DgIXpc
	jpaXOmN9XDgNRUiJ7PdEzElocyHXSPuurhWMRSaUSkKKAZ43VFjlMdXkWtgIHyhBQhQ=
X-Gm-Gg: AZFdTZcYg+r/Et1Aj8LZ2AKCrLPhKjbtnXkGk5o8tPlhxPHJ4X04XmXuEPbL+6la6DH
	lFgq9PN7OOlW8RBnNU4esTiQLvHn8vdYVp4H8dxD41M1kyWhmZiy8+w5IxB2MJoXTORK9RDFf2i
	nZAQmmsGXUmlDR3Mjo2g2JXFMAjdom60lYMuL0ashhadFDSckm0L/gTBdeFALbG9LSIVnwGBVU0
	9siMV4sN8yR1X+IpH0J89PMbDULdAf6qDt5Q0za6ZSUPfHoa8+pbv/rtvcLYtjxMuUTey4+LJNJ
	WAUOKyaava37UzZNuKHTWIPo1JbczcREABymDTDiRZtH3YXkQU4GxT2jtbUApgaGawWNqjt0qtw
	ZHhB/nElWn3YRmNqTyLsZJGLF+0aMw63w9zfXBDU9uWl90wLz0ZWNQKxJ3QqYUufnLwDZG6IUhw
	Wwb2yQrQqFq3ocMhBunvp9vFsw7nQ4RRGD+eiTem+zrfuzGDvmGmPyzlhhoTX54rZ1BPn6O+GIO
	mlNMUwtFWqLZPJ6kVEmlsLs7xiFB4V9AbGbQgOvyN0RVdmBKpnHBEb9WkNgGOwSBx0sZWhp5kEq
	oOwi6U2xlEQAE2D4J8/rtXAZTdSzuJMbITWIKZVdP7uc1B865sxG6s92syjEviSeyupxGybkUnV
	052eeDSiW+sZTiYjfmDSsBFCRCl7HSuY6XkENzNU=
X-Received: by 2002:a17:906:c103:b0:c55:93b8:9deb with SMTP id a640c23a62f3a-c564b34fd93mr260638666b.20.1797349465045;
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:24 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 00/11] iio: adc: add Samsung S2MPG10/S2MPG11 power meter
Date: Tue, 15 Dec 2026 15:44:10 +0000
Message-Id: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAEpgIWsC/x2MQQqAMAzAviI9W+gqDvQr4kG0zh7cxgYiiH+3e
 EwgeaBKUakwNg8UubRqigaubWA9lhgEdTMGJvaOqcPKZw7uxrTlE7kzz56GhXqwJBfZ9f530/y
 +HziiHLReAAAA
X-Change-ID: 20261203-s2mpg1x-odpm-232022609a05
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

The Samsung S2MPG10 and S2MPG11 PMICs, used on Google Pixel 6 (oriole)
and Pixel 6 Pro (raven), contain an on-chip power meter. Each PMIC
measures the power or current of up to eight of its buck converter and
LDO outputs, and of three external rails sensed across shunt resistors,
using a multiplexed 12-bit ADC, and accumulates the power samples.

This series adds DT bindings, an IIO driver, and Pixel DT support for
the power meters, providing:
  * single-shot power and current readings for all regulator outputs
    and the external rails described in DT, the voltage of the external
    rails, and the battery voltage;
  * a triggered buffer with up to eight inputs and the accumulated
    energy of each buffered rail;
  * hwmon support through iio-hwmon nodes in the Pixel DT.

Some behaviour is not covered by the datasheets and was measured on
oriole and raven; the driver patch has the details:
  * The PMIC sample clocks are several percent off nominal (between
    -5.9 % and +7.7 % on the six PMICs of two oriole and one raven), so
    the energy uses the sample counter and the time between accumulator
    snapshots instead of the nominal sample period.
  * External rails read differently when only one external channel is
    enabled, so all three are enabled whenever one is measured.
  * The datasheets only give the maximum measurable shunt voltage as at
    least 30 mV. The driver uses a 32.5 mV full scale, as the downstream
    driver does; measurements against the battery fuel gauge favour at
    least that.

lm-sensors shows the power, current and voltage of a rail with the
rail's label and their units. A sensors.conf can name them differently
where wanted, e.g.:

  chip "iio_hwmon_s2mpg10-*"
      label in1    "vsys_pwr_modem voltage"
      label curr7  "vsys_pwr_modem current"
      label power7 "vsys_pwr_modem power"

Merging and dependencies:
  * Patch 1 is a fix for an existing MFD commit and is marked for
    stable. The driver needs it: without it, measurement data can be
    latched only once.
  * Patches 2-4 are the DT bindings. The MFD bindings in patches 3 and 4
    reference the meter binding from patch 2.
  * Patch 5 adds compatibles to the MFD meter cells. Until the DT has
    the power-monitor nodes, the MFD core warns once per PMIC that it
    failed to locate the node; nothing else changes at runtime.
  * Patches 6 and 7 add the IIO ABI documentation and the driver. The
    driver includes the binding header from patch 2 and binds through
    the compatibles from patch 5.
  * Patches 8-11 describe the meters and hwmon nodes in the Pixel DT and
    need the binding header from patch 2 to build.
  One way to merge this: patches 1-7 through the MFD tree with acks from
  the IIO and DT maintainers (or patches 1-5 through MFD as an immutable
  branch for IIO), and patches 8-11 through the Samsung SoC tree once
  the bindings are in linux-next.

A fix for a NULL pointer dereference in iio_read_channel_label(), found
while testing unbinding with iio-hwmon, is sent separately [1].

Tested on oriole and raven: single-shot and buffered capture, energy
against the sampled power at 62.5 to 1000 Hz, accumulator overflow
handling over 20 minutes, device suspend and resume (pm_test=devices)
with an active buffer, driver unbind and rebind with iio-hwmon
consumers, KASAN, kmemleak, lockdep.

Link: https://lore.kernel.org/r/20261209-iio-inkern-label-v2-1-93d6bb75ca0a@linaro.org [1]
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
André Draszik (11):
      mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
      dt-bindings: iio: adc: add samsung,s2mpg10-meter
      dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
      dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
      mfd: sec: Add compatibles to s2mpg1x meter cells
      iio: ABI: add power, current and energy attributes
      iio: adc: add Samsung S2MPG10/S2MPG11 power meter
      arm64: dts: exynos: gs101-pixel-common: add power meters
      arm64: dts: exynos: gs101-pixel-common: add s2mpg10 power hwmon
      arm64: dts: exynos: gs101-oriole: add power meter and hwmon
      arm64: dts: exynos: gs101-raven: add power meter and hwmon

 Documentation/ABI/testing/sysfs-bus-iio            |   15 +
 .../bindings/iio/adc/samsung,s2mpg10-meter.yaml    |  123 ++
 .../bindings/mfd/samsung,s2mpg10-pmic.yaml         |   29 +
 .../bindings/mfd/samsung,s2mpg11-pmic.yaml         |   29 +
 MAINTAINERS                                        |    3 +
 arch/arm64/boot/dts/exynos/google/gs101-oriole.dts |   51 +
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi |  342 ++++
 arch/arm64/boot/dts/exynos/google/gs101-raven.dts  |   38 +
 drivers/iio/adc/Kconfig                            |   13 +
 drivers/iio/adc/Makefile                           |    1 +
 drivers/iio/adc/s2mpg10-meter.c                    | 1705 ++++++++++++++++++++
 drivers/mfd/sec-acpm.c                             |   18 +-
 drivers/mfd/sec-common.c                           |    4 +-
 .../dt-bindings/iio/adc/samsung,s2mpg10-meter.h    |   74 +
 14 files changed, 2439 insertions(+), 6 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261203-s2mpg1x-odpm-232022609a05

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

