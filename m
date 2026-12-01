Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131189;
	b=2Lkr1wr/6N5QahJaYE+QkyMCeYffLFSs4RwVnPrp89fak8leTpI+8sduuixm0eUrSaJx
	 90QDwYb37Scq/0a/tZPO9UoYNSzB85D/UUzFammET+PHpnyEIqYIXDDIvLarVTXrguv69
	 UaAAZxXLjgDS/bzYn4mjwqEH8buxTX4wJi/hDQESDP9y5XiKY2aLLwRk5f9N1H+RmJ7jt
	 DsD2RHimuBnH1vU58K8piDqev5OMngkT34e+yy3LGDRCw4QKZ3i7TZVDK2c7OaV2q8n4j
	 sMwcYkcSiVCQcu9iOvWKoz1pc4RhYC23EH7/pfMHde8IWQ3H2EhALcthi8i3E8Pje3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=hzcNdq+LKjA/8TIdvw1XlDMPlFi4AXtfe4yhVP04TEI=;
	b=DGpwm1cCl1ii0w3P9FgW34+WTe/6u83Lqr86S8rR7AsplWKVsmrL5zJDVt8hEmswNSFP
	 If0xnYmZHd84lJjbWoXI3Opobh/sZBXsraT/euekPx+r21ETHQj5OHJmaarV/XeN8CeF2
	 YjTEC4PYfLd2ngC7ZunfgcYM5s0D2CHfTcr+Lc8onjH/aXv+vJxJRptkvBVT1v+48WpG0
	 E6HLaGdV42dWriWHgxT3CXic06Cr+IgCVs5FdgZ5pZ6km1CnPd7VqbU1J4LOVPQ1tsC90
	 9OMWX1ybBN4X6GtO253u6HJrV7d4xgb0F/4L9MHSSijKd2s64ROQJpO0wlfILCJuRmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="E/Fb1TnG";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A020606A339
	for <linux-samsung-soc@vger.kernel.org>; Tue,  1 Dec 2026 13:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A020606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E/Fb1TnG
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5188e4980fso1021600166b.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 01 Dec 2026 05:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796131187; x=1796735987; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzcNdq+LKjA/8TIdvw1XlDMPlFi4AXtfe4yhVP04TEI=;
        b=E/Fb1TnG8qMQsZ3RRM/PPyB9i5hD0DDmLChpSKyRPzI33lLXPbsgz0wleiGk7gABUa
         8bJCEdc+JiaOBTNb1V1kH9BXAu6c4KQqv7KsC2N0ctbZfiWVQ94KRIidVgtqNXQ9qXgn
         7l2W+conRqadtlTtT1CwnNYYyXCiW1yAvxN43xUxr2kR7omyILT0FV4kXRzeLImcYlLC
         FU/zKm9LkyMJ5M8eTjlO+n6JTmn1AIhFSrHQgwNG7FyxgTeA9DJuQ/7BVMxPu2iVFbA/
         C6jaC/KKb7U1K4RGow1W/mRJZ29JfDn7okrVn4LZf6PbpJ/VO6r65sJcicygZdMVR738
         yd5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131187; x=1796735987;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzcNdq+LKjA/8TIdvw1XlDMPlFi4AXtfe4yhVP04TEI=;
        b=su6t5qkqDULO5LxKA5De8B9T71eaKJpyqQyidfARA4W7udfLLBSP+nZeuMGsBba29d
         Bdpz+ntw+QN/Sip3u2/sdL7tLayDIPwGMOepYA3V2/BOGffJ+aR5yPKF0VU9wqApKcQl
         830fpgxUNFKRZUXq8TvNRT+cmyuEGhrAZaZwivfenyey7c6dwKOPTyi51/BEVR7vleSU
         dSmRrjRmAd3jNLm7gD98RY1lL5Hzvy0YapQvYqsS3pOnfK8a11T+UOHv/oZ1z/ckeOui
         7lsXYECJCeq1o8x8D+P2AhXHtqI6IrrdE6SJIUbDhIwuO1u4aEcUZTgp8FMmjDTgpL4b
         9Rrw==
X-Forwarded-Encrypted: i=1; AL+hErHuTLzCmHrUMWtldt4YLyD5tfm6zXkxf7KU3VfzUgTgS4/Vtcnus/arrUjo7/TIiRtJtotBJ+TglmxwSMRyQAcq2A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9k6weMiWE0nh/94ityRR+2C3LvLhM95u1g1jlUVRtf5XjeRLX+
	Wn90bL/eYQzvDuWpfv0jS+HYZXIzS3tOheLwsu6Gji1WLZF2aTsQMgbZ82xrJCkaNfY=
X-Gm-Gg: AZFdTZeNISsOykvCUU6QDQvB+Rr0bTVtSb3lGk2uYegs3RegotxBiNaubpsAsulWfoi
	kI6yojkTe43fVlnslftMxQ71+h20wHwQu7R2qO70CtyLwB6gk93CqMmCM5xbLsAngPFOW7Ni+bd
	b4Qx9LUUXlnI/s1wPSoSioSNiIMQcz0PXXFhf4eZudztTPvWYwFOb5tYGJ2tNfKnHcK3z5dPmQP
	wq3O4cTFquva0K0O0vwWvPhxoqWqbgVgoU89Tt3QhcQhGyjCKf5m/exWCyTZhkYiXOBfYqsfWg5
	eYGQd+FKPezTOZJPwHxWCCfqA8lIwGYkDtcsYUscocye9h608VXrkmNBPVe1mh8Ef6UPBGASMgY
	qDxwcYP8HvDurprH7X86Tup97VWGfPHfSlHDdkoK8WhivGXmznQ2SMarUgkSq4N6k4QKRJaQwLy
	XxMjN6nNSatGY3v8f+/qBUMTFYUB44eBP4xwfDUpWMbZ7VhOOTlhKNOgYya93t8sgWK40JYfT8Q
	6J9XEOyuh95tRuzSDxDBFVsphJ+C1K9CiKdodGBaylxwTlmRtvHC2E8ku4aU3C3eysLyMi+AEAa
	3mh0F4xm+AZzQKSUjC8TCmn6/SdSNQZhRVrm3NyTi02tn0cI8QlMzXNxpCAhGLh9BTtdzNy/IeG
	s9tDduCz7AlQws6SixUWuECxH81nuQKNLApS2G78=
X-Received: by 2002:a17:906:2445:b0:c51:257b:6c3e with SMTP id a640c23a62f3a-c513a84d6dbmr2365707766b.10.1796131187585;
        Tue, 01 Dec 2026 05:19:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1243292966b.62.2026.12.01.05.19.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:19:47 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 01 Dec 2026 13:19:45 +0000
Subject: [PATCH 1/4] arm64: dts: exynos: gs101: raise critical trips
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
Message-Id: <20261201-b4-acpm-tmu-irq-storm-v1-1-265039ee23d5@linaro.org>
References: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
In-Reply-To: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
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

The critical trips of the three GS101 CPU thermal zones are at 105 °C,
only 5 K above their hot trips at 100 °C.

The acpm-tmu driver programs the hot trip into the TMU as the
temperature at which the hardware throttles the CPUs, so a loaded
cluster is expected to reach 100 °C and to exceed it briefly. On Pixel 6
with all eight cores loaded under step_wise, the big cluster zone
reaches 101-102 °C within 22 s in four of four test runs (two boots,
sampled every 100 ms, load stopped at 101 °C), leaving only 3 K of
margin before emergency shutdown.

Raise the critical trips to 115 °C, matching the temperature of the
final trip of these zones in the vendor kernel's gs101.dtsi.

Fixes: c916d3263609 ("arm64: dts: exynos: gs101: Add thermal management unit")
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
index 5ca8360ee97e..b81c332e6c42 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
@@ -46,7 +46,7 @@ little_hot: little-hot {
 				};
 
 				little_critical: little-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};
@@ -86,7 +86,7 @@ mid_hot: mid-hot {
 				};
 
 				mid_critical: mid-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};
@@ -126,7 +126,7 @@ big_hot: big-hot {
 				};
 
 				big_critical: big-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};

-- 
2.56.1.839.g22a8290db9-goog

