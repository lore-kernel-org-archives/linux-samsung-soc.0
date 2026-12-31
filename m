Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683362;
	b=Rp4i6mGD2duSt53AcrKiaedgoB6QA8BF5zv1+crueLkGVFSF7Tb/qrbqzIs+iqgQ4uc4
	 g7xriUz3kb+NAMdXctn/pHH2Ua2CoA+u6xxE8WZ6G4wWGWTWAKQhqjMmOd41Z8ZYdKGm4
	 3FaJJ9+vRBvheuLKM52nqdYrzAOKCCx8tUdg/JSw+N3X3BBX502Qlh9Ilc7YN7C3+E6iW
	 pXsaYgj8bNEatHJiQRTSQvMlhSs27M86xPjQPeMthwDSIm1Ze4cBK3caa2rYVRIObru1a
	 QSFdl4ipK2c3MVAlfkxu5waAh0HJDleu2xj/tDhAyBOouHiIO3lJ65UKD3ypDiy7UyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zToVDMgr7hdSxtZx8dD+ZMtU6aCpVMZZFTPR7uqpf9c=;
	b=o5clxUHNkuCmVOtEdMapNobF8317+xXxVKZhGesnKcTI4MIoKXt42MWSq6yKpqAvYArs
	 V9A2YOO8TZ1WYi9mtVqAc6irfUyZJ4NzBJO2RfSDwTRuxXa8jrzz6rfTH3tcHtkmpJ2Zw
	 g0nTigHsLgx0DtCX5VO9hL5hVSsKB6zbMrO0UDuLsMXYRh0hMizoRFGztubABCR3bgsQB
	 ncWLm+xGZCu+5Zf1QbRkAqHi33n1H3hzKY57pZEXRe0Qyl31IZXoYL717VNC342VKeGv3
	 V+bpFx88QkIEe/V+AzavBTKyRkDxbFrKeVIfHfYuQqyMp90s+c0oFbEgTqwSM71f+bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cu0e4qmq;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C476606A699
	for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 02:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C476606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cu0e4qmq
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5624bc0023fso25171471cf.2
        for <linux-samsung-soc@vger.kernel.org>; Wed, 30 Dec 2026 18:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683360; x=1799288160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zToVDMgr7hdSxtZx8dD+ZMtU6aCpVMZZFTPR7uqpf9c=;
        b=cu0e4qmqkwrkG/KtsAxvSjrfX6SbOAT427p2R0pA4/kLXYtHtm3sdcx46kXySCsOvW
         VmcScMzIZ2hCxr7alTpxCOS9gwni5ut2l2xRoIkDiY0qYEko7Wop63PrdmS/tbkjQ4rs
         YGiSeqefIDpRGjS0jYFU9xkA+Ra6R/J7YCTfg4q0qmGoRJtXjE77cRahFif54K7msZ4v
         cjRf0frjqWX55PucRmJbBTrlcIG4CJpGLK1s2cp3ZcsKhXfAwhS6CkzfzrjgNkEmY1yy
         wXTMoXEnSnQyHt3PuGh11FsFxSCKKNoj5NJmd3Q7cfaIJ/9csuiihZIvzkYd0gBktQXv
         GAIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683360; x=1799288160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zToVDMgr7hdSxtZx8dD+ZMtU6aCpVMZZFTPR7uqpf9c=;
        b=uI69enB0KZn3aWHiYBx2K2LD5e8i071kwRjk5QYz9CrfPp/GJRzTFbd7mJSogOox+G
         9eIM687OOhfde3r0BDWDrm6u/mIc8hJkItFrWh2EXAhA8dkLX4uhRga6xGOdnDPG4ffg
         Oj9ifh69+jICSgMpDDeN2766tVZtKo/KAMW9xUBVv8ZIkB/dNiQEtWTvvLqL3ueea4fY
         93rf2nwTPK0/LLFdugXK56g9Kvqf+6LdExcL/uwdh7Hu9kabaXnR0kfXxfH3/IXllP6M
         HuISCHQBf/ZT+1V4PxAxUJni9o7nMMxJTqsOHq734ddUh7DDV73kSidgE/H5kKwV7iBw
         76tg==
X-Forwarded-Encrypted: i=1; AL+hErH8bD2CRt0eDZNfruYPoiMQQLFaDof+5YRd4Aj5pa90HdDN+8H+1kr7u+84BHyX9CdCkh45pUKYPO6DpaSOSi6fLg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHoiK9thpoUrRAOhGDvepWEpQ4TW0o+9iNQbWyBCmKNv1/Sf06x
	vZgJreMH/rJK824aAwUWwAlfVvXuVaKwM/AKcNO9NZuBqhwXBboOXflK
X-Gm-Gg: AZFdTZf8z43/NxEB5adp8mxcDeVw1N7h29GTsMnqEbX8T7JCC7xGLVi79OHA7oXclSn
	cj3rBZ/hZOKTs87rM96zqSm104hGwmzKMQJxMDGWGSEFqPmRUBzoT1WWnK/P3b10TcqPRCL/YRf
	RoVghBhExyulT/yZfI2KeGyicjt0BRqtdhfcjr3iRD2d99A/F8EfQdotGlF54p5TIOe2OmCdpww
	eRturltAGM2/nG1aepPoF2/Ek4K6LjyYYM4HMqhqSxskOi5dKTrrYqrwzgmU4BaCPOCAPsV6sdQ
	GfQ8YRw2ElIkGqVXGWiYTMMyMsicV5QgEB4HRAPzyYpe27WULDars3UmKIoe9P1Cbch7RRSn6Q3
	EM1+Go+Ele1bs35iLZvomUxvFVKTxXzjXOZz629E6Dq/jQeMawxaaF6gVYAIrs32nbt16cFJ1Jh
	7Vsi4f/SFFuk3QSLdSdI1aBHIChOtqkmBaiYHuiLBP3NZlMPZO6OM4MMpZeS4qnJUF1k8TD6MSX
	W++bPzKO6GfSKV8AT3JiDcEpuY6wpDgsucddUU0lcbO615TXILjNT2QRm/c62a76epqJQLPXC6Z
	96FMaqlvzxHCdKk6u87p4kDu1H7jiUrjFlaAqT9mLjHdPxqOgqFWTpnqpqpbqmt8vqwUV1Ml85i
	zif1AE0e68ox01zN/rdwSqOUpUpxDoi+ibhRolAYJnGOACBTXPRKyg8lT6Ayh
X-Received: by 2002:a05:622a:1a93:b0:560:8e21:f54d with SMTP id d75a77b69052e-5608f4d4e5cmr500982871cf.29.1798683360350;
        Wed, 30 Dec 2026 18:16:00 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.15.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:15:59 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] dt-bindings: power: Describe the Exynos modem PMU
Date: Wed, 30 Dec 2026 21:15:48 -0500
Message-ID: <20261231021553.365721-3-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021553.365721-1-trijalsaha2012@gmail.com>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The host has to power up the Exynos Modems 5300 and 5400 and release
them from reset before it can train the PCIe link. Describe the supply,
the GPIOs and the connection to the PCIe root port. Only a Modem 5400
needs its clock buffer to start, so the buffer is optional for a Modem
5300.

The PMU provides two resets. A power cycle returns the modem to its boot
ROM. A warm reset keeps the memory of the modem, so that its bootloader
can report why the firmware has crashed.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/power/samsung,s5300-pmu.yaml     | 119 ++++++++++++++++++
 1 file changed, 119 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml

diff --git a/Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml b/Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
new file mode 100644
index 000000000000..867fc100dba4
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
@@ -0,0 +1,119 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/samsung,s5300-pmu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung Exynos Modem 5300 and 5400 power management
+
+maintainers:
+  - Luka Gejak <luka.gejak@linux.dev>
+  - Trijal Saha <trijalsaha2012@gmail.com>
+
+description:
+  The Exynos Modems 5300 and 5400 are PCIe endpoints that have a PMIC and a
+  clock buffer of their own. This node represents the signals and the supply
+  that turn the modem on and reset it.
+
+properties:
+  compatible:
+    enum:
+      - samsung,s5300-pmu
+      - samsung,s5400-pmu
+
+  vsys-supply:
+    description: Supply of the modem's PMIC
+
+  enable-gpios:
+    maxItems: 1
+    description: CP_PWR_ON, turns the modem's PMIC on
+
+  reset-gpios:
+    maxItems: 1
+    description: CP_NRESET_N, resets the modem completely
+
+  warm-reset-gpios:
+    maxItems: 1
+    description: CP_WRST_N, resets the modem but keeps its memory
+
+  pmic-reset-gpios:
+    maxItems: 1
+    description:
+      PM_WRST_N of the modem's PMIC. The host sets it high before it turns
+      the modem on, and low after it has turned the modem off. For a warm
+      reset it is set low while the modem has power, before CP_WRST_N is
+      released, and stays low until the next power cycle.
+
+  dump-gpios:
+    maxItems: 1
+    description:
+      AP2CP_DUMP_NOTI, tells the modem that a warm reset is for a crash
+      report, which the bootloader makes from the memory that was kept
+
+  samsung,clock-buffer:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the S5910 reference clock buffer on the SPMI bus. A modem 5400
+      needs it to turn on. A modem 5300 only needs it for the low power mode at
+      shutdown, so leave it out if the host cannot use the bus.
+
+  "#reset-cells":
+    const: 1
+    description: |
+      0: power cycles the modem
+      1: warm reset with AP2CP_DUMP_NOTI, which keeps the memory of the modem
+
+  port:
+    $ref: /schemas/graph.yaml#/properties/port
+    description: Connection to the PCIe root port
+    properties:
+      endpoint:
+        required:
+          - remote-endpoint
+    required:
+      - endpoint
+    additionalProperties: false
+
+required:
+  - compatible
+  - vsys-supply
+  - enable-gpios
+  - reset-gpios
+  - warm-reset-gpios
+  - pmic-reset-gpios
+  - dump-gpios
+  - "#reset-cells"
+  - port
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: samsung,s5400-pmu
+    then:
+      required:
+        - samsung,clock-buffer
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    modem-pmu {
+        compatible = "samsung,s5400-pmu";
+        #reset-cells = <1>;
+        vsys-supply = <&vsys>;
+        enable-gpios = <&gpp12 2 GPIO_ACTIVE_HIGH>;
+        reset-gpios = <&gpp12 3 GPIO_ACTIVE_LOW>;
+        warm-reset-gpios = <&gpp16 3 GPIO_ACTIVE_LOW>;
+        pmic-reset-gpios = <&gpp8 3 GPIO_ACTIVE_HIGH>;
+        dump-gpios = <&gpp16 1 GPIO_ACTIVE_HIGH>;
+        samsung,clock-buffer = <&cp_clkbuf>;
+
+        port {
+            endpoint {
+                remote-endpoint = <&pcie_port>;
+            };
+        };
+    };
-- 
2.98.0

