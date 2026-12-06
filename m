Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524950;
	b=N+AhsPqwLRhVFkbT6ZG06ZtlTulPqr/zvv/ACPL/xnkutoBr2fRMrYTpHfhUWYQX/QjT
	 gdSMQcBoToJ+x1LE412stEKlUIUza+l5KmYqVpic3jQFuL8CY8Nmux8mwm8NmZNyZZJxF
	 ApOxsJZq8WoiIcw+tW3kKlpjoAmELdNRXNHKvm5gJGwIutC6PZrmF4uZzTGKaTc1UBUIE
	 +U8EZYACTTnU4XJ95XbX1UuN3r3TZDFdkb7adtxYHzMwgyc9UHHXtSZa7Es5mKllLHQxw
	 bZwB4THjkb1qhuWmkKwBKN4IMOYRWN0ZZj3iLEBv/H8qbCMls6jsf+fdBo3QQF4hnrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=uXA9omn15hZeeXgVxGhqCgx3Lx6s4+WL85c7b2rj9FM=;
	b=wpeQUl7PYaTvrsdeyv7fqwYz5Q+nTf+ofxDqybJ5f/ZwFC8NidfMvfqQQQHqrFhGlRvI
	 MstFGGIHfH0q31Wk6J4biGp0yuPFBjdmcAnOmojH/+Gt0H7HNFdIGGfyD+Bl+wn9w64CF
	 tSmqCjQqDHFg7NwLqPilvh2gVQZ6o3mdFPzrqemm/qCkX+o/IWkfKW8rnpL2SQsetWzyW
	 kcweLYtNS3vV0a6pq5uRP4jt/2mgUzjtPb8MruKM0xHohlbBASmkcWxBQ9Eb9xIc3BLQV
	 XHmHwYnjPUPq2rTlQaMOWbU1O7FUZNiL0ZqrX5cVic55SJwQLM45kzTX2b2s+2OtxWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="wn1zZ/lZ";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26653606A32F
	for <linux-samsung-soc@vger.kernel.org>; Sun,  6 Dec 2026 02:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26653606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wn1zZ/lZ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so24537405e9.1
        for <linux-samsung-soc@vger.kernel.org>; Sat, 05 Dec 2026 18:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796524948; x=1797129748; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uXA9omn15hZeeXgVxGhqCgx3Lx6s4+WL85c7b2rj9FM=;
        b=wn1zZ/lZrHByQSvDBVJ5aZMjl2OZzte29lvklqttDxFF9zxd28Qdr/YKva/8C4qv8V
         O3Q24cYJCHP0BLxpnUOOzCKLs8wutxyir30m3YlQgydg4uveAQZigv0UUWi93UdQro76
         /7wZjINO6s3tyxLxoThL8I5sPS/990RwMtkQ5ahiQaXm6Cm4oFa0gp8OgcG4EibUT4wu
         g12+Xo1YyZ/06wOAtFD5UYndPODFLEndBfWnq+XKjXqZeflxMuIiL1G/uwZHyc/yEkQM
         o+OD53bYgkxsenfz2H8pKOit8Ip8cFUFRDXlXk/98fM6aoYZCegEckFsFJSw2hnshOu4
         PM/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524948; x=1797129748;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uXA9omn15hZeeXgVxGhqCgx3Lx6s4+WL85c7b2rj9FM=;
        b=Rs/nrgl0aqEdzsGs3z07Q+ZRWdcum7POOvmOUf0oXfmW0lBf/I6gVB2Ahj5PgOoge8
         KbB3yGgS4KSGK0TJ3gh7k/FSvBHDnYmasWaRjZs+CKgacrolMFpds+jmoy+bog7rz7Qo
         lk6ftpl8XnFzWbMMO4Xd9suVBIAmzwgRcdhJblVjGTRKkNQVAoVdsvjSqozYIgMZqa6H
         TXpNJM+UE3n0YG5y1J9Z80BrMfMfWEWHPHT5XpXqkoCKWdMI34Vw5U18O2mnynOPrPiZ
         FnJ2fBWjeIAHWNbc1zhLH/1oRaIvptXfzP+oPRTMSRCOPlVxaXXSU7+09ernDjpw/cao
         aWKw==
X-Forwarded-Encrypted: i=1; AL+hErFTAZRLgdJZUBPd8inlyYIM9dChVQ1hvEJuVyZ/BMyZUJHNmLe1iZCan1MO1ETXby6sXBU7raFBXn2hxlp/dIULuQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9uwmGxB6MGFv1oq6XXaJSsUOQV4Hmswhda2wwdb6Lv0jC/6eKy
	+tA4dMHHejbM4YyCRgzPLmw5K+DTZ46u+rbUjMZeYxLIGr3dBhQcjnuW6UFEBRiXXOg=
X-Gm-Gg: AZFdTZc7IvtPQ+qNoOFSG1KOMknDTdDzzuJOyQAjbNU35qc1pAWoYWK0LgHvLb9sE22
	TdYaRC+7dwYMvlDQnIR8ABavRJLIV3Kc+TpJW5jXRV7hHo7tnc9Kt15SWLpAYiptoRwZur6zP+W
	/V/9s7HemkANCZDQwwlwluTlR9YI9AZq3bwrrhmTVOxnxk4AlBrRR8tkIGSx7DPMHI7KaA27Trw
	F0iWD65qNqp8PKJt8KN/wr/2QK7Fg5wY6auUHkEJBNdTIPbY1EwDX7LauFyBnUqFVuXgoCA2NOx
	/pE7qb+VbKH4Z6+4EaaL0OyPjGFG31WqMwzEDU+1S3XOqzi3cwmEMe9puRGUWh57oP+Co46zgcC
	ZrtjIAy8p+bImhhEhlJA7Lyau1wQUpmWTa7j6Hblctd/1Rnqu+gNIfBsFUYwvySakYJMgbZPnI4
	fonv6ksJ/M46OolndBe/UgTPlY6F3EV+8OEAPAUggS7dhMhP3janc5PJD5kY18iaF1MueV9OdOS
	HSvrt9DnOxVTw4iBLKsUUEpgzxKr7Tu9NZTbKs05krHUlNN9hcDgC/LBgTD0ZI5KDLPlLAsJyt2
	9FgwjuyGZ156GVST+3W0vpiiLRgatEM0yVCp/bqaigCtzSpyPcHs/EkBp909hNu/EsTgB/XrXjq
	2qgTIKrxADco2yrvQbkUPY0v89ZmXjQEQUNVwjB6IBcSt58C0P9fpSx126P+nKpZv//Ty7omAxv
	GS3tWleY0=
X-Received: by 2002:a05:600c:a105:b0:4bb:5d38:259f with SMTP id 5b1f17b1804b1-4bbeb8a5089mr102646675e9.12.1796524948662;
        Sat, 05 Dec 2026 18:42:28 -0800 (PST)
Received: from [127.0.1.1] (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1703f80sm72773515e9.1.2026.12.05.18.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:42:27 -0800 (PST)
From: Alexey Klimov <alexey.klimov@linaro.org>
Date: Sun, 06 Dec 2026 02:42:12 +0000
Subject: [PATCH RFC 2/2] clk: samsung: acpm: recalculate parent chain rates
 on Exynos850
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-e850_acpm_clks_unstale-v1-2-3eda94959b0b@linaro.org>
References: <20261206-e850_acpm_clks_unstale-v1-0-3eda94959b0b@linaro.org>
In-Reply-To: <20261206-e850_acpm_clks_unstale-v1-0-3eda94959b0b@linaro.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Sam Protsenko <joe.skb7@gmail.com>, 
 Thomas Turner <tturner@lineageos.org>, linux-clk@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, 
 "Claude Opus 5.5" <noreply@anthropic.com>
X-Mailer: b4 0.14.3

On Exynos850 the ACPM firmware does not implement a rate read, so the
ACPM clocks are registered as children of the CMU clocks and
->recalc_rate() returns the parent rate.  The clocks are flagged
CLK_GET_RATE_NOCACHE, but that only recalculates the ACPM clock
itself from the cached rate of its parent.

The parent rate does change behind the clock framework's back: the ACPM
firmware reprograms the PLLs when the rate of an ACPM clock is set.
As a result:

 - clk_get_rate() keeps returning the rate cached at boot, which breaks
   cpufreq and devfreq;

 - after clk_set_rate(), the cached rate of the ACPM clock is still the
   old parent rate.  A following request for that old rate is then
   dropped by the early bail-out in clk_set_rate() without reaching the
   firmware, and the domain stays at the previous rate.

Use CLK_GET_RATE_RECALC_ANCESTORS instead, so that the clock framework
re-reads the PLL, mux and divider registers of the whole parent chain
whenever the rate of an ACPM clock is read or set.

Fixes: 13634cde9771 ("clk: samsung: acpm: add Exynos850 support")
Co-authored-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Alexey Klimov <alexey.klimov@linaro.org>
---
 drivers/clk/samsung/clk-acpm.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/samsung/clk-acpm.c b/drivers/clk/samsung/clk-acpm.c
index d5f1e73e05f8..2a9a164946b4 100644
--- a/drivers/clk/samsung/clk-acpm.c
+++ b/drivers/clk/samsung/clk-acpm.c
@@ -128,12 +128,16 @@ static int acpm_clk_register(struct device *dev, struct acpm_clk *aclk,
 	init.ops = &acpm_clk_ops;
 	aclk->hw.init = &init;
 
-	/* If get_rate is set, the SoC relies on parent topology */
+	/*
+	 * If get_rate is set, the SoC relies on parent topology. The firmware
+	 * and the hardware can change the rates of the parent chain behind the
+	 * clock framework's back, so re-read the whole chain on every request.
+	 */
 	if (drv_data->get_rate) {
 		pdata.fw_name = name;
 		init.parent_data = &pdata;
 		init.num_parents = 1;
-		init.flags = CLK_GET_RATE_NOCACHE;
+		init.flags = CLK_GET_RATE_RECALC_ANCESTORS;
 	}
 
 	return devm_clk_hw_register(dev, &aclk->hw);

-- 
2.53.0

