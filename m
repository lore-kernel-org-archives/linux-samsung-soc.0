Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980833;
	b=PzX/393A2bmiWKVMv27vMFbUcZUCyEKGf5q+xHjoOWU/hkxWFFfzpki4U/bHOe+Dd3Mm
	 MSQ/u4OFjmrUoKf1AZxJ99n501XQ0amyi/qhMMZ6o1BCQeVV/K99I6/Yb/bdg3dGm++IH
	 weRbZXxK4xhQ3ToRb/B79zOPkbtQaUP6j1A9VMHMJr7hgDVCmbGGfv2RVEB6QPODkPJXC
	 JGRPB9IWZ9Mtu+P+WkqgJQTwgNN6hHXS1bBZtsAprY53MZ3OKOUZ6qgtKx9w7zVU8lrFJ
	 hngNZAiK2XQXbLrr9YjPh+qTo3nEx58LqiiAoTaT+4PEx5waSByZMzI98tkfRTSbpkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XXOmYALJ1Al9Z6SIWyOyNkX9LqQD5oR7y0L4KSzj+S0=;
	b=VdwQVcDiq35CGr+aXuZapfRYoMF/wDtlG0ComAHRlkJ8zXTHpR1wKd+5fHeQkZyoYP5I
	 sVZ33fPhQsNA1BSUJkU43Qv87yJbOw+eKzbTh89ESOlNYhAqFwSIPF6sGzfS/kCnB1kJS
	 eDVDe3SDNcNDcNP7zk0Cm64MI087xbhtgnDgBawZXF2p2uqS0QkOrk1l12QsKX6WeceZJ
	 C9ZO9WbEImfo73JZONjZRHSnzIBotbio+yq2VAsH1/8+gPLl4cmWRW/H+iK8/p0e4h7ZB
	 +HzcUHHGkRMopTOYwVBBxZn5EkG1u5pWlwACGnhN0UPNHSFYNOjo1xVd2Hll51NUzFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exQJYT+h;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0FF606A325
	for <linux-samsung-soc@vger.kernel.org>; Sun, 29 Nov 2026 19:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D0FF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exQJYT+h
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c17ef1e18cso6308008e87.0
        for <linux-samsung-soc@vger.kernel.org>; Sun, 29 Nov 2026 11:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980831; x=1796585631; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XXOmYALJ1Al9Z6SIWyOyNkX9LqQD5oR7y0L4KSzj+S0=;
        b=exQJYT+hWxC8nRvbfDTYBRGph/dVufCidmlYgMGTsCHjBE3AirbrYhrQv56YeW9fky
         y4IeWaBPEhhfjnnifMq6N+cYHwS70DJOLTDQFVzXxONXC0am3y8Q8plAEL1KdMPMCN67
         gVu6n55pnM/bJ4f7XpSlAu91oOQE8kUe4AujkYxt2a0leO/0ppsmOj82mSJTS3XahTAD
         bcgu2psuKYvQmRE7clNEbuyL63/OMCmPVfKpSiTJHMQEHZY8XTYUt7D9wG/V8j/HVg5h
         JgIRaRvYMr1jC80Bhr7inf8V+RrxHE0qCyIu9lIUzc7WS4kX60TGl4DSYxaRbDduQ5F1
         eoAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980831; x=1796585631;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XXOmYALJ1Al9Z6SIWyOyNkX9LqQD5oR7y0L4KSzj+S0=;
        b=LCEM0j511pwjB6E9xbZrtK2JKyVbaEkBgec+4SjN2Y0r1BCY74F5RK0mjhbuGwOmot
         FnufV4pI4Dpv28UDzO8GbZARi0nLTOtFrbAh73wV3pqSVO8GqofZ6dMZT63U+k2OwUum
         z/ZfW7MMfNwxQqVHoCuMboDt1tBMgG8Kc6a4jla5OD3vi2zB2gkfgTcckR6twyfkapPR
         fXxh9h+8BDgguW/gKtJoPMecqkMbdG4xQatS0hNzV5RHOT88Lefqju95U60+qPNtAckN
         2Mry/rfVPy9Gv0B7nFNX0ns6Xnf9zSNjMvzYq7Ze0BX4gaDxChH8S3ABjpSrOqwE2VeF
         fw+g==
X-Forwarded-Encrypted: i=1; AL+hErG87Inj2kgRa3qs76ArrCFahsC36mm6UN7/YRnOIjbuR/3GeYggvbLg71JbaJXFgfJi8kpvUeWj51orhoDB+ojmQg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/tHXVZ4nF+WXAxC2Cg76pqiPHLxBzGCm0UpAHTrOgJ6IK10DB5
	Yma4bVvUJmB32P2HZK/HMUd3x/bExGWcl6sY1n/IpADkDjtLYtfV7pwd
X-Gm-Gg: AZFdTZcV5v3bNEwo0NLHpXrmGqSiR0uBwHPHHpA+sirWwDTBLh7hlJ+4xONLYHB29J6
	v+Rl2Vx26iTGHKTEc8Hn28DbaG8Trtg1Pn7ptU6oPxNpdoNFdDHyMJnQAOrjBnKqngDu0DcT+N2
	Z5r4Mb6hOs6buJqSLMdwPai5outcvlGSqjFTImiVkLN6zbB6Rl+N77Oswu4ezr8n9cJtmYgRgRt
	SJchPoWRLvzMIfP1/ddhb4bVL9tb77Z5IUnvGkDajnU/Iraxef7mtaZIF6u1eqqp5UEufsRPvzz
	ONT8B7wb/nUylZvW9PKyIiynVUxsjt/DuYmaSGCDx1LYFFNoxlyjHEcFo5s2eqj3xuUifpMlVtV
	p8cQjWf8OyASXRDGnmMr/y7k9cZwBjf2KOU7PS+eJBpaMxwuVUSDnL1RkgMXEq005aScxP2oyc8
	NBT6lja+Eap/V8uKxQ8wE+s5gVthkcfulj2WUF/uRVtwbnAlGFonjya4JLUjUsCBu/p/tTgAZ6h
	zvqmu1tb/+Wcex+YibUj77M/Ag2Y+zpp9yu8kvdjskIWBBaEe1B95okWAFWX7K8lhgguH7d800S
	3bStVFLgCMROPFp/JYEKTHQwvqTIqQ==
X-Received: by 2002:a05:6512:3f18:b0:5c1:56a1:9549 with SMTP id 2adb3069b0e04-5c1bc7fe767mr9182024e87.11.1795980831259;
        Sun, 29 Nov 2026 11:33:51 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:33:50 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Chanwoo Choi <cw00.choi@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, linux-samsung-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: samsung: exynos-arm64: Propagate CMU resume clock errors
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033933.2.16274950563244133260.pattern-ext-106.14@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

When runtime PM resumes a suspended Exynos5433 audio CMU, enabling
fout_aud_pll can return -ETIMEDOUT if the PLL fails to lock. The
resume callback ignores the error and can restore registers without
the required clock. It then reports success to runtime PM, allowing
a later suspend to release a clock reference that resume never acquired.

Return the error from clk_prepare_enable() before enabling temporary
parent clocks or restoring registers. The clock framework rolls back
preparation if enable fails. On success, the callback keeps its clock
reference until suspend.

Verification included static
review of the clock and PM paths, ARM64 builds of the Exynos clock
objects with and without CONFIG_PM_SLEEP, and the kernel patch style
check. Runtime and hardware reproduction were not performed.

Fixes: 523d3de41f02 ("clk: samsung: exynos5433: Add support for runtime PM")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/clk/samsung/clk-exynos-arm64.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos-arm64.c b/drivers/clk/samsung/clk-exynos-arm64.c
index eac59c8df6fa8..e7e88df15e53a 100644
--- a/drivers/clk/samsung/clk-exynos-arm64.c
+++ b/drivers/clk/samsung/clk-exynos-arm64.c
@@ -359,9 +359,11 @@ int exynos_arm64_cmu_suspend(struct device *dev)
 int exynos_arm64_cmu_resume(struct device *dev)
 {
 	struct exynos_arm64_cmu_data *data = dev_get_drvdata(dev);
-	int i;
+	int i, ret;
 
-	clk_prepare_enable(data->clk);
+	ret = clk_prepare_enable(data->clk);
+	if (ret)
+		return ret;
 
 	for (i = 0; i < data->nr_pclks; i++)
 		clk_prepare_enable(data->pclks[i]);
-- 
2.34.1
