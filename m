Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662390;
	b=e2hjksxrKWtye9975Aq+z39OaAvuRVJCdUqLjz8sN30HpmHREHwI1qwfc8RvwyervCFB
	 XA7P9cy/WZDeRCC/ck4xfvwQC7wi0D+I+/JlI3RFctE3c4Y9W7A7w4iqUu7oeVbIDb9Zl
	 e5kXuBQCY5Il/7M+7nveCy3gg2Itam6zz2lrDNYBzluY27dHsiyZsXV0rvtAzHaClo+GV
	 0QlHGP+zE5ukww323Vl4ggUn+bVzk/E5t8cW4NRHAoL+PjUcVZJk5e1Ue2q9SFX8/Jivc
	 AP6CLaKATo5WLrMPgHm17ijnQH9KbiQm1R3dWgZIJ5Hs73cFeHijnmd8ZTkSeescOnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AzP/BepOGJN9bB0Cv8U3xsEXsUmPefBAW8/5sKoMzd0=;
	b=qXErXw6PedDl8Zeph/QE/cmbt5n6vIpCupv114+svVuqaTu1w1NznFAzyvGL335/NrUz
	 qMsplS1jrXu8Md2jFbHHHEveOiChX6jHDHFS0rvD9gYMHCg0yjqRguIiFE6S0vQdeblZa
	 kmVCqfPjE20mU9RkXkX0pk10PFRB0KrGfPI/BO6QMPnRCx8qxP+E8V9esI4/9hkC1RWyp
	 Z5TZCqOIqSuPyOMDWlRoo914d5mzSloI1qHlmbQzkIkCfbVsbzLUYIMKR0/4+9zlqIC2f
	 jjmEtQuGGAW4lH6mbhfp5HIwxmxEAh8IpdMyzCDqgxL1ncjj9Cj2kk7wBrQl4K6O08w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="soK6wu/Q";
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11431606A32F
	for <linux-samsung-soc@vger.kernel.org>; Mon,  7 Dec 2026 16:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11431606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=soK6wu/Q
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso4418428a12.3
        for <linux-samsung-soc@vger.kernel.org>; Mon, 07 Dec 2026 08:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662387; x=1797267187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzP/BepOGJN9bB0Cv8U3xsEXsUmPefBAW8/5sKoMzd0=;
        b=soK6wu/Qq7nGyaCc2bA2BGFJTzsFZflw+jMja7VFW6VzfS5kz6WgMjALHd5+3FGy4M
         ER27angAidjNPYa3fraAKGSGSuXbGbqek0fB62yrOJlzoDrv3ZaAK70yNc4F8DbwJHur
         kSgBz3jvxVi3g6n1WsfZ9o9g8YgDP+Q3NyJU03Dnqjp9ywyYXe4ZdiJJq4whvaz0u21o
         dYXZT4Bf0EdTFPREUvygNb9HY2chUK3sYOLZHzpi4V4+lKhF/m/0uJFTPsjb63H16yyt
         plk7yJ1o0FXUEZqPwSdYuj6SanpCzv8JFUEiEAeHnODuOSpPNiG//FAXyY6/UjbFxCVD
         h/SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662387; x=1797267187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AzP/BepOGJN9bB0Cv8U3xsEXsUmPefBAW8/5sKoMzd0=;
        b=t8di5IXjUmCVzvt+lhvPfOswmxBeYz/SfUmC6J9Vh7fM3IKpIqlJIUCWGDK3up+5EW
         McQb6H/oNKuc7s3AfbIIsnJBhZ7p6xHxa4sW1b+i1lVU4Zt447gLvf1mEsvh1pShrzvt
         dmPwXEMqBNAHDLLSmh5F4rHiISm5rXNmipdj4123ppaThX8io1sAjZKfPhCrZzT2YUUY
         mTSHO0ukkjegk5La0YDsyG8Wva6rxD05ZJo21XeEcl/Ey6bplRcDq3qesoEbTaUQJIE1
         dKPFFaBFOJRVYPX9DPNaEMRSK1tQPbDdHuR2Xbs9BOUutkOGofp1tcMGUaDkRkCqemfb
         Mo2Q==
X-Forwarded-Encrypted: i=1; AL+hErFe8prwTHajut+YAne6xv+k2k7lJaukCqG5JcTgfBPkFZfZGje25Yy7uYmmHAYQu8i1E12fmJcfhZo7BACof4UaeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHD5arInW/+WhFrJhj5WqzjxZl7GVk1wPV52R4yutbyp4V/fLci
	kLxQghEOy4kF9iwEdt4qxW9e28ZxDnGIseSaj/PNrFusV4jl/TmdFn6zipwuy8XBF4cM5dRsIXh
	h4rIKrx7niA==
X-Gm-Gg: AZFdTZf/vH3qIbTv/0pl81osMEbK14zi7DM07uivqd0QcGuuDefnWzr/XePCFuOPb4m
	iTaLkHjk2JLZlsoVThgUAb9oSmW6Xtj50K0swLVwlYAmrEr0UVY+bvTWjQh96sB2eIqr84Ro2lr
	KY7Z+hMWv2+UIsQUNoT5kLChBbODm0v3QRTyDrLRIRDa/VVgtQhi9e0Pb7k9joYd2I+MKfiApGx
	7vmzZ2K8cIKKvVk8f4rldub679H4ec7IHV13cueQlFka7YJTQd/fJGwwFDS/3TdKtXdsgjh1MZU
	+TUl/E1D9RW/NdH/uikVCZ5zpTkh3xav/Bk6wawc0d/s6XfJi/ZV2k1xHPrvQodXApgmoh1woEr
	uqAznZ+QrsjKMCm7o/7Hi77nYZEFTtFyFTyY2tJjQTEbiVTul3EbALyuEEQu5DN5bxKoWtqlQdr
	PlYs1is9TrPn7EpBDUZ+Hd1f6cbnjsYFuFmLqVaSAp/hqbG8mhgp/6c5gh9paBVW9rXNyDGa9iN
	i9gXX8cgrYF6FWib5pBQ7JfteGF7gq2jJ8bmQBZTza8t8py3SGdeRCN/TEdzgJ+FcKXqZpdDlXn
	bO2+a8LVgl71ej8IXNuhx/sjwxxdfaHl7zVJhuQtJVTxDXmRYRRBwsCKbSbC0PsZ8llmO3UuD5w
	4x6/PLPsz5Ch1MopXwUA9Qn6xnMdYPrlgjuaU8eE=
X-Received: by 2002:a05:6402:249e:b0:6b8:791e:5d4d with SMTP id 4fb4d7f45d1cf-6bcc0c6220bmr6103035a12.27.1796662387534;
        Mon, 07 Dec 2026 08:53:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:01 +0000
Subject: [PATCH v3 1/7] arm64: dts: exynos: gs101: raise critical trips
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
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-1-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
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

Pixel 6 can shut itself down for overheating shortly after boot. A
debug kernel (KASAN, lockdep) based on next-20261123 with
"thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling" [1]
and unrelated pending fixes did so in two boots, 67 s and 68 s after
the kernel started and about 12 s after the login prompt, with no load
test running:

    thermal thermal_zone0: cpucl2-thermal: critical temperature reached
    reboot: HARDWARE PROTECTION shutdown (Temperature too high)

The critical trips of the three GS101 CPU thermal zones are at 105 °C,
only 5 K above their hot trips at 100 °C. The acpm-tmu driver programs
the hot trip into the TMU as the temperature at which the hardware
throttles the CPUs, so a loaded cluster is expected to reach 100 °C and
to exceed it briefly. On a non-debug kernel with all eight cores loaded
under step_wise, the big cluster zone reaches 101-102 °C within 22 s
in four of four test runs (two boots, sampled every 100 ms, load
stopped at 101 °C), leaving only 3 K of margin.

Raise the critical trips to 115 °C, matching the final trip of these
zones in the vendor gs101.dtsi.

Link: https://lore.kernel.org/r/20261125173959.2198116-1-christian.loehle@arm.com [1]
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

