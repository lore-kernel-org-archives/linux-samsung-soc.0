Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131189;
	b=W3X+kogAFeX97+gZ+OXi6VR6crVg0uKd+V0LZugKziznwsS480gvp3KxFag8+2685NUY
	 O3ecbuw/KuaFq6dG+6qR43OApWNsOZ0mw+FBpMIjS/Sz5ML81GeOh/mW40yHlH2o56YMF
	 JHDakE6TiEgiPEAneMOCFcDXRMT83hLmjsNrDxO6kf63+RGLm3TA711mWDVJTykzJm1sd
	 w15dZcJsB+zrH23boq+8yHPlm6RXfBMl5a7lS43JfuztiP1Tex0L2MiK2kjvbwNBjMmmv
	 EbrJ+Hjqw+Ol0GU0IMYFFSFARclbnCIxNaG3quTEo0vlUVhYE9oV9XohzjSpvE8kw9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=tyu6vGbYhHiZaZ5Cxgq8uJaaby8f83LERQBlaK4Le+I=;
	b=PG01/SjabkmKkpa1FcpjYQqcqnQJbcemF5AC8f+HDtzU1hQa1rV45uzOrCfOmtUxbKWC
	 vTpdnVRdNIBGMlUFIyGUFbYEiWaEIrMWfym6qUCtL63X2Ye2TpsR89y8VSCnhVZF/2epa
	 A3lUm4jfviYEmZ+9KkhFgrnAJxPvDNeuXT9IQa44ih4n7VKEXRgZ31n1u4jtvYmsZ1jNC
	 xiU/jjGrlWm1JSrDefs2AU132MgW6Wqc+NzejQeM1fuJVWqpHk98EYtHLT8UF9XC5WvBu
	 6ALkdLUYOxCOIubI8STaXaJeeCElYv0WaSqXZ17TUVLzs7q+0l5u/ZTwxathEuBwXcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Cij/ul4n";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29DC606A327
	for <linux-samsung-soc@vger.kernel.org>; Tue,  1 Dec 2026 13:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C29DC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Cij/ul4n
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4d427836e9so1548180366b.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 01 Dec 2026 05:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796131187; x=1796735987; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tyu6vGbYhHiZaZ5Cxgq8uJaaby8f83LERQBlaK4Le+I=;
        b=Cij/ul4nD33CYmMXvx2L6tDr1KqMUU612Iul+tc16cHyW/gRgmmEFR5KFmw6HzgrmM
         DSwd1NqonLNaUGI3yr5+vuxYnJOCh88+0/OfOo7XSd4TYPj+GmLXKla/XsdNEcymfgxz
         3+xnJ8XKQmPnVto6Vs2JnLrLQhB3bWzFJ0wFQrV8e5NCVboPWDlTJs2XVUyxk+R8mzv8
         Ec/og6Bg+P+vkCjc45zDm/aFYB0Jfb9JWbPJHNIilDRIdN/PLbGXCB7/EJYcRI6KhZ1r
         K34pqbNelBX/clBuo3oJxQGaCoQGWrjy4hlAY+TnW6rfVf2SBoSzdEUe4UAgJbUtMXr4
         CdMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131187; x=1796735987;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tyu6vGbYhHiZaZ5Cxgq8uJaaby8f83LERQBlaK4Le+I=;
        b=rid4ekQNrruGX05Z6tkeTc3N4YSUiWRln52DcWHTBhZSrRTXmII2k+XaypJFPwfcE7
         +CubVYrKrYrtIGM0U29GcFsjGefUmTQ0Dt7dFZ8ImJ3O6mDcUUnGsTOv4WrjJmC1IoEW
         4sN+3//ko94rRa3m0KxSFLzz1btRszkOwJhKkclblz71NDbrv8jsHLmCmMitRRnhjN6o
         mQluTwPwEH8KuAXpi6ynhHJKCM6+ebGBK+lQ4l54DZWn5Ipm1k76DqM2ITbvrqsLVQKA
         jkCKI1adkZ2/cTEY8EWqDeSKBCH8DeFiz0jqsf+g/MLQt/7MT79t389ZXkIeKgqwNCwF
         0F0A==
X-Forwarded-Encrypted: i=1; AL+hErFYqJwQIMaIe1obTyvWfhwV2mFWpW0bCr4/+HGO7JOdHlfwSIIlAbraSCuJiW2nyNyGvQjmLqx4eEJGr0cLTiL7jA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+XAsWWq+0CoirWFXdc4DXyArdNQfNMr1JmafRv1CwLZts+BXM1
	TTjRuQT+/C4NjA+xyZi/vAiotrm4pUtf6f1+vd3cX+/jLv8yPGWVGljB3kSRTnkqGzA=
X-Gm-Gg: AZFdTZfaG/ixoRR7ragB79McDoQx3VTPeXyeBUUdVOk+BpPZXPlFZfVEkNdhxMdPICU
	iIaNMhpRUy3ZJOZoIOKCYxCH0WbmUaI9tia3raErlaB7KQZ+nclo1Xvb4mWf7dp1kQdUMEzQlNx
	QZ1GSu1Co9WyqFW7zhIu5cNAYAUKWgq6yL+gyC4irASkhsniRiVxI0KfyHAFfcj+TRRAeQ7IPSa
	2xoA2H9DJnEapYERu1yFWMGshFl29FTbIW+Zmj4hIO7RSr5IpukM9gXmonCMJDYWV2vHTiwcWgC
	r78qKLcw8MuJmPCTa3iQxBKCZaTpZEwgpggfkMLYB4Wwug3TOtrc0R6KELXlNXwDqYAInRnYZ68
	PspKUqesJ8H4AqEoqCOkfJwE1ypL3J+Z6fOV7Ai063JCNNG86iDyUJbeLOD0yLQoh8KHC1Dglxu
	Uda9skPG7CdKzRjcZL3huzASUsnYJQ18h+fVw1osR4Ol8fWad/ulxv909ryXepKxox9euKU2lzI
	bXeHr1ID2ioZtqiK6gcA1BcnpfYdnBDk8hE+FKbXkJK2W5cHuxjh0dz1Bw1eL6vi/O9cvq1rk1V
	M0LJBLfTddG1yGefXDc/nHXbeqw9hRzgOgzGXDnSkQiM43qXnH7jJUQZhlXvLMt1vJLPv/oiCzX
	4VbwtOk5MNFGKKTRJtw==
X-Received: by 2002:a17:907:3d10:b0:c46:cf73:bdf9 with SMTP id a640c23a62f3a-c513aacef81mr2939470066b.21.1796131187055;
        Tue, 01 Dec 2026 05:19:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1243292966b.62.2026.12.01.05.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:19:46 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 0/4] thermal/drivers/samsung: acpm-tmu: fix IRQ storm and
 tune GS101 DT
Date: Tue, 01 Dec 2026 13:19:44 +0000
Message-Id: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAHDJDmsC/y2O227DIBBEf8XiuWuxxoBtRVX/I8oDl6VGCnYCJ
 KoU5d9Lkz6ekebMPFihHKmwpXuwTPdY4r41wI+OudVs3wTRN2YDHxTioMGOYNwlQU03iPkKpe4
 5gXc8GGsliUmz1r1kCvHn5T2e3pzpemv6+g6ZNYXA7SnFunQCZ+RKqHH2NmjHPbdaTYRBKClpd
 DI4Rd7KP3WiUszr19Id/m9J1GKWcz/gPCEqQHBrjqVGs/XnndYzfZmc+jb3yU7P5y+tCztr9gA
 AAA==
X-Change-ID: 20261127-b4-acpm-tmu-irq-storm-dc0fabb5e387
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

Hi,

The acpm-tmu driver wakes the thermal core in a storm of interrupts
whenever a GS101 CPU thermal zone is inside its trip window or at its
hot trip: on Pixel 6 that is up to 330 interrupts per second while
power_allocator throttles the two Cortex-X1 cores. This series stops
the storm and adjusts the thermal zones in gs101-tmu.dtsi.

- Raise the critical trips from 105 °C to 115 °C; today a loaded phone
  comes within 3 K of an emergency shutdown.
- Poll the CPU zones every 10 ms while throttling, give them
  sustainable-power, and align switch-on and little-mitigate with the
  vendor DT.
- Add the ACPM TMU set_hysteresis op, which the driver fix needs.
- Stop the interrupt storm, and report the trend of a zone relative to
  its trip so that step_wise does not depend on the storm.

Pixel 6, non-debug kernel. Columns are TMU interrupts, peak temperature
of the big cluster zone and the throughput of a busy loop on the two
Cortex-X1 cores in million iterations per second. "base" is
next-20261123 with the prerequisite below applied, as ranges over
several boots ("patches 1-2" and "patches 3-4" are from a single boot
each).

Both Cortex-X1 cores loaded for 8 s:

                 step_wise                   power_allocator
  base           49-694  99-100 °C 1.02-1.23 0-2650  58-85 °C 0.23-0.72
  patches 1-2    187-223 99-100 °C 1.14-1.22 125-142 88 °C    1.05
  patches 3-4    3-5     96-99 °C  1.07-1.18 28      81-83 °C 0.49-0.52
  patches 1,3-4  2-6     96-99 °C  1.01-1.12 29-30   81-89 °C 0.48-0.52
  patches 1-4    3-4     93-95 °C  1.08-1.18 4-6     89-91 °C 1.03-1.14

(In one base power_allocator run the big cluster stayed at 500 MHz and
58 °C for all 8 s, below the 80 °C switch-on trip, with 0 interrupts.)

All eight cores loaded for 60 s, step_wise:

  base           101-102 °C within 22 s; the test stops the load there
  patches 1-2    598-793 99 °C      0.84-0.89
  patches 3-4    8       98 °C      0.81 (run 0); 101-102 °C in 0.9 s*
  patches 1,3-4  11-75   100-101 °C 0.68-0.74
  patches 1-4    5       91-93 °C   0.70-0.79

* Two warm back-to-back runs stopped at the 101 °C safety limit (32
  and 30 interrupts), 3 K below the unpatched 105 °C critical trip.

All eight cores loaded for 60 s, power_allocator:

  base           165**   75 °C    0.46
  patches 1-2    44      92 °C    0.75
  patches 3-4    272     82 °C    0.44
  patches 1,3-4  368     84 °C    0.42
  patches 1-4    4-5     91-92 °C 0.69-0.77

** Single base run: the big cluster stayed at 984 MHz (<=75 °C, below
   the 80 °C switch-on trip) for 59.98 s and the mid cluster only hit
   80 °C for ~6 s before staying at 799 MHz (67-71 °C). On patches 3-4
   and 1,3-4, the 272 and 368 interrupts are repeated 80 °C crossings
   without sustainable-power (~4.5-6/s), not a comparator storm.

The vendor kernel polls these zones every 50 ms; 50 ms suffices for
step_wise, but power_allocator oscillates at 50 ms and 20 ms with its
default gains (see patch 2 for numbers).

Merging (suggested split across maintainer trees):
The series is ordered by tree so that patches 1-2 (DT) and patches 3-4
(firmware + thermal) can be merged independently in parallel now,
rather than holding patch 2 for a later cycle:

- Patches 1-2 via the Samsung SoC DT tree: no build dependency on
  patches 3-4. gs101-tmu.dtsi is in linux-next only so far (not in
  v7.4-rc1), so both halves target the same merge window. Even without
  patches 3-4, patches 1-2 match or improve on base across all three
  tables above. In separate measurements outside the tables, boot saw
  35 TMU interrupts (at 120 s uptime) vs 91 (110 s) and 113 (62 s) on
  base; the only observed trade-off while waiting for patches 3-4 is
  noisier moderate load in 70-79 °C because switch-on drops from 80 °C
  to 70 °C (30 s mid-cluster load peaking at 75 °C: 91 interrupts and
  259 ms kworker time vs 26 interrupts and 7 ms on base).
- Patches 3-4 together via the thermal tree (with an Ack on patch 3
  from the Samsung/ACPM maintainers, or via an immutable branch):
  patch 4 does not build without patch 3, so they must travel
  together. Tested alone on the unmodified base DT, patches 3-4 stop
  the storm (see tables above; separately, 3 boot interrupts at 105 s
  uptime and 0 during 30 s mid-cluster load), while power_allocator
  stays throttled hard until patch 2 lands.
- Patches 1,3-4 (if patch 2 were held): step_wise is no worse than
  base with the 115 °C critical margin, and power_allocator keeps
  throttling hard until patch 2 lands.

Prerequisites:
- thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling (v3)
  https://lore.kernel.org/r/20261125173959.2198116-1-christian.loehle@arm.com
  Patch 4 builds on its slot 7 handling.

Tested on Pixel 6 (Oriole) with the step_wise and power_allocator
governors and with load on two and on all eight cores, on a non-debug
kernel and on a debug kernel with KASAN and lockdep. The debug kernel
had these pending series applied on top:
- usb: typec: tcpm/tcpci_maxim: lockdep, wakeup and vbus regulator
  fixes (v3)
  https://lore.kernel.org/r/20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org
- pinctrl: samsung: keep bus clock enabled (v2)
  https://lore.kernel.org/r/20261130-samsung-pinctrl-busclk-v2-1-52e7897cd54e@linaro.org
- phy: samsung-ufs: fix gs101 OOB read and use counted config tables
  https://lore.kernel.org/r/20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org
Without them, a lockdep report in tcpci_maxim or a KASAN report in the
UFS PHY driver switches lock debugging off during boot.
Not tested: suspend/resume, Pixel 6 Pro (Raven) and probes colder than
about 10 °C.

Cheers
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
André Draszik (4):
      arm64: dts: exynos: gs101: raise critical trips
      arm64: dts: exynos: gs101: tune CPU thermal zones
      firmware: samsung: acpm: add TMU set_hysteresis op
      thermal/drivers/samsung: acpm-tmu: fix IRQ storm

 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi   |  23 ++--
 drivers/firmware/samsung/exynos-acpm-tmu.c         |  29 ++++-
 drivers/firmware/samsung/exynos-acpm-tmu.h         |   3 +
 drivers/firmware/samsung/exynos-acpm.c             |   1 +
 drivers/thermal/samsung/acpm-tmu.c                 | 138 +++++++++++++++------
 .../linux/firmware/samsung/exynos-acpm-protocol.h  |   3 +
 6 files changed, 140 insertions(+), 57 deletions(-)
---
base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
change-id: 20261127-b4-acpm-tmu-irq-storm-dc0fabb5e387
prerequisite-message-id: <20261125173959.2198116-1-christian.loehle@arm.com>
prerequisite-patch-id: e76cca78612886c74f766e2724c499e67208fcae

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

