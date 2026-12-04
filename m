Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378728;
	b=xXt07MBJoXU0HIMIhz3wxeE5Xcp6lE8jaub8OShWuuHUvCNfCVQFyft9W6NvPvnambyh
	 xfYhK2lNuTSh2M/YoOHvs3JCys7JAQGtW92emInSCxN7l6/dPVcSamjwb1kPYCFs9vp/5
	 eVG0450aIGGxmGG1IsSK321TPrqUE3jXFENg7roLqo7yQ+wG2HzPQKzbsItLOWbs/I64C
	 Mjf+Dds4lcnIgZAbXVHGzPg9zjSWW6pW76kwApIjkHxMLw+7UxoBEgS/+seiGDKA9xSR+
	 +sTa/fn1Z6DD5/Zucf6FmPYMwGn2m9vUUWAjPxgiaZQ6nPD9yUJOcz1oqGnyvZwaUkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TEqH3Yo4M/9DyubuSiEa4uV7R6KbERy4FUP3UdyRcTw=;
	b=RBeQBfkX5JAhsuAEfQHRtRTKvUMGBgHFMWowdWNSVePP9KLQrdvxDFmlM5/E5IqKFg+j
	 gyhrbPaah10NFQ5CK7IGASoP0hgUHLf/RL88fLhw/Eat6AVLQZ79wyQKPQTkqVtH2+lfe
	 4VLf35NXhOjZ07xjd6ldCKgXzTrKARhr4x+vBmCnH9g33WP6HeAXP0htnZbMDXMoAqln1
	 s8vOI94DFiBo+cnCRmP1xpMlpVQUJ2uUqCoX6SNPb8QfHl+IxQ51iQX9uiazuvr3odNR2
	 fNlga44Q7eOhYdDP5uvy0x27t5pb3EI6bWvwRjadr2nXnDBxjZ2C1yozlFM1moZG+YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p9OO1nja;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EEEF606A335
	for <linux-samsung-soc@vger.kernel.org>; Fri,  4 Dec 2026 10:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EEEF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p9OO1nja
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c515369b627so119244766b.1
        for <linux-samsung-soc@vger.kernel.org>; Fri, 04 Dec 2026 02:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378726; x=1796983526; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TEqH3Yo4M/9DyubuSiEa4uV7R6KbERy4FUP3UdyRcTw=;
        b=p9OO1njayQNg5j3gdsF41CYVEL0i0UmRMF3J/PdIj33chE0PxRySe4Cc5azgeYvEV8
         l1kI3m0w6mtPnz0KaHJ76dPQsgiGnjJQ9ryQuSZyPjYGyhEQD97z2g3tnbmytpauw9xD
         arljujNu4IRi5NNHGOJxn83bSk0gaYr/0oGYNiSVh+cWVFRO1VINIejtCl7lu2vx0A6A
         sVkKhRMUynr8bsVvN1w2R8Y5eknddTjPmgyaSGXcRCZ6di80hdaXyDXxxZr82iG49J29
         c8qB8VvctJWziWTQQRU4hvFQPIeOvvaD7qz7isbpBl6GrT6KbH771WoLRM3XIklBisRq
         KTSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378726; x=1796983526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TEqH3Yo4M/9DyubuSiEa4uV7R6KbERy4FUP3UdyRcTw=;
        b=GX6E8qVzV9mZZyZc8+Epv/Cg8r3bNY5y25Tge+KKg1wlYUqWj84jQpM9/krkdcZCq2
         TTaegN8hKaX2+qxs1LEArCPQeTMkTvtQxdfDhp28uLnVDcMHn/QKCQAilLWTcAqFoTUr
         G6XjPv7j3yDHFOQtgEjndjoKk0ihS9ty5/OO1wVhT0taBEAkoUoQzeUNmf1LeHks+iLb
         i7PiTdhfhdTTVwSlgZIanBlLJU9ypBYT+vW+ZDl8qnPZD0/WAfyA6I2a++LoyHgU/DVu
         iRRs57U7+fROpI8ENfICCcVXlYKzNv+wgmEb9ch7AzkVPpNtkKm+56JUv3svb6cTwZ/5
         8u0A==
X-Forwarded-Encrypted: i=1; AL+hErEG3aQLwEFkE7NsHTDYPFkDZIl1tHF9QJN3Et8qpUvjM2mwjomxd0miBgW5rHPAtjxSKzb48KGBlg8GqZjHc1Dx3Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/VwBvq7ejJilECvP/FjZWI7/MVQ4cwLlkaeZAd8+wBeknyrzS7
	5a+jPhDOYgOHoHP7ZRfeGEVV7hsGy40nFcua+sOz0/CidCTQkrq7Oib+Caw2wx38Yf4=
X-Gm-Gg: AZFdTZc5wlRDd+qEZUgs43FRtKvDVv6X3sX5/nMOKrMRfVK0F5r8qPxMb+zgp8DSTSJ
	PLozcUd6UA3rsjX0wNygXUvLKxBmULXAFau4WA6WlBf/CmhWIZ8ByGmVdigYOZfESkpycDVtj6q
	fuBK09ASp9vRtFQtlD5aZjHRwXe3wKyRO2tygrE/8vupUFLeM8VYFV2ekWjIFzeQlSUsZ3FYoo8
	PmF1TFPeWeVR//LyD5KEPmVLvVDWpf6Bk1U0aRYUeOPMthIb0yZUkQNJPl3YlPzy1uh+oLnUwkb
	5UXl0ivPG/Iyd20OXa5H6frVq/d/inmyYRJZwXGBmg28GTZJxxrOIVYOKHb2sLEvag4Hq9t62zJ
	5fe+RbVauRd4ajaexs+eZ8301DWNLucwWM9DGHgybpF1+bFp6NtLZbj+Cz27Eeai+HbVpO74AGK
	38HdfeZzzoCBGGG+SXjG6RD3/DUpVtX6mk35UW/TYAEgcfUGECEn8R0SgSa+76RmMkEUCPeglBM
	aq4Uhdtj2jecEhMvOdBx2deX41Yj7VfPVhQg40UWk1xzux9OZbBHEwQ6lFcq8HIGQ99gNWFj09J
	A5JdYJVr5YWi1HzAy74/h8YVrdoFndIitZ7CMx5MqkjY6meFqT2Flf++KuVO1nmDhOUA9SEO+ei
	b+TQ2bNQKc8jQhCVnOg==
X-Received: by 2002:a17:907:802:b0:c49:8fa2:4a22 with SMTP id a640c23a62f3a-c52624c4ea0mr97554966b.41.1796378726092;
        Fri, 04 Dec 2026 02:05:26 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:25 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:23 +0000
Subject: [PATCH v2 1/6] arm64: dts: exynos: gs101: raise critical trips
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
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-1-614fe39140ce@linaro.org>
References: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
In-Reply-To: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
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

Raise the critical trips to 115 °C, matching the final trip of these
zones in the vendor gs101.dtsi.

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
2.56.1.915.g69d5ec7298-goog

