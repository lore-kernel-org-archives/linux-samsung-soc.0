Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234791;
	b=t1ZCz0GfaTPw0k610pnBgQXmwSct09DkdzdHGFEISlUX7h0P4OMWgBTgEfbzZWJkPN8V
	 MTH9fRFFzLxkIFpdcbPf6U60YhLj2CK4/3SxwkLftc05GdGyd//bmjdNBIemSXIK/BYBK
	 m4jcnrWCxXC4wW0MEFLECegcokziji9/hhERpX8uuwFwYc8vM06DXKHQxy0NxZypSs2cg
	 3CIBvMuPXOYmPE5lTR18JaRIdBtMdxIzq3uq56mzQQ5mys+CoSi5VnKaZsOAIf6VgvmLn
	 jRDCV5S+TyhgKJ1JAq3thm84vs+6lWp/nQPO4KYzQO5VzuWuLsuE/1PIJodrUhSCWzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=6+omB8mX9+Je7d66/M0aIBGzKbW8sVZti0YbNAZU2I8=;
	b=1b5WquVi4KtYHLxGig7CIHADKCPeeMTxarQeiSCOUSwWzNwLfUjP9Id4nbN7kd8vCdXR
	 ZmicFu61+BKbOIYXlt5XetMioz8uVG+6SG106JvVf3EgIukVrUTA+UzGGgyeBNrdghry7
	 231lfQKih4ViJzDqYDDEPiHpMFENhWIbMYP54uyGTKn6KkKWVCMT5FAhCKeVGNp7jnCJG
	 OgrVWBoFDCkcjfRLpc+C/gymx7kzxp65BNH+Dzucd4olERgrrq2PW7AXi/Mn6olLQSj5F
	 y5Dsg2wasXryHcQX3+apYjEpM81lPudUxMtfeNjSYd/OpAv7XWB1OmE5qBym52pZS5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LASQEzKv;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EB6606A327
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 07:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7EB6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LASQEzKv
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so20835845e9.3
        for <linux-samsung-soc@vger.kernel.org>; Sun, 13 Dec 2026 23:53:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234789; x=1797839589; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6+omB8mX9+Je7d66/M0aIBGzKbW8sVZti0YbNAZU2I8=;
        b=LASQEzKvZhAD0FPQrAkDjlAf3571FwDaX1dmVxskxLbIVXLBUMlNSpYmXdnqNXt+85
         CdWXW1BMrT337B7mnYNAEbMVG/qNUWvyE5R1XStfQb6KXP15vFrOy0ju6jYnYVI2vLLu
         aZcAY3sEBo+zm2jydawfDXL6kd3TV7cp3ZcsPtktcEZsvJN9sD4eBqjtnqQMhXdocPCq
         ELtNVIdZMbWYN9QhG8ZsGfJ5EK9JpT2dgtofovLB+WLOq6yC0A5I/xievtbfnMBwXcQv
         iMTvzFvCPncUoPQF73FSqgyvYngCgY+zocr4Y1Dh17pA1kSehikksMUOFfUjYMc75XGj
         KUdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234789; x=1797839589;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6+omB8mX9+Je7d66/M0aIBGzKbW8sVZti0YbNAZU2I8=;
        b=RyA9SGuoXHDM2fEYkIYQ1krFKSQr61Nsjh0AVGzBM8qFeqx20KMzwrZlqU0k6r0qAL
         r37IcEKJGVp8ehFdAs4Nq21oLV7+CF0BqWnmcijlJa1I6ggpMHOPWYEcXheRusOTnzz+
         nM1ipsZxBmQi0HcizUI4M53O43y5cIiml/XR6FyfLwUWFEQC4Rj6JogkpQTaD99cl4p6
         OZcLin/rRRpWSPldsCCA1UOZBA3GRm2+cjCJzQJErKl8UAumsVx5f1jpyeyaFeHM+1RU
         NxUB1Q704WjrdUq5MiYssFsEthxCVrDjNrcxm8HGkYy+f6aPXlPJ9UyRxZWwRWgmPViv
         YsNQ==
X-Forwarded-Encrypted: i=1; AL+hErGcpZ7L7/u1GvXQhOEIMf6gRKxqwXprRfzUp/feoaH8QhPYGP4EdlfEaMibxjmphBiQAhmh2PTEtCiny1mMmhOFjQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8SCENYDJC1fFo0omxezXujtQxlct8AfhkKvKjDk02LKT1P154e
	LgA+99fFc7nt2Bg6xoEKUebb7Iqma8+w8/MtGTb7zLFeZhHx5pLdMxhF
X-Gm-Gg: AZFdTZdewTCU8ny5kk1tyv6Eyf713lvdBPLgzwjw1NyeQEk0H6UQ4V0rQ/M31ij0R1S
	BCb07OMxaZVvPjN198gkdag3NYoRMZtIyLnytMcFewrNPbT5jE7xmkG9Zio1VEjlK7G+CRMjsKH
	eP+fsywFCBU+W41XTXbw5Ng+xbLG2p5lvdV3+eCJHMWxkoyXR8ExNYjJ+hLsrFukZrBp0zrBlPS
	+fYUXCy4/PjPTJHhXN2k1vhVkaKaAHz+8obdn/UAv80KcO5GIPk34KNwojlxTN8yF/9gJf6802n
	0wnoOBBhOGNg140fLl1cK3QBKUo7UrZ6mLgU1X7BWCbkaOtVkWkmM4V1CFTVeLz0R2/j1JE6Brh
	jCH531k3X0JyBiEFugKFeac+j/rDLCPwS8ydgjIA0pv3C4Oe2FrMRVg9BdizXxJlP6rwm0yC6WP
	PZZ90XgBD3nmz2ZsrJwsfO6698jmrANWngvVS3Pkck2DZt0OR31rJOQBDqxsEWKiTOcV432oV9y
	0uh09BuA/5lQvBJyn3t/X5eBdmyOneZQOX063bAxmubIBobokES3og9aX+PYesw/QOtnqVYMY9g
	EBEW0kzjNegFdcV2UR/Hylcqfz1aVnLKoLwZZ6l5q177Ks8s02uBng==
X-Received: by 2002:a05:600d:82f1:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc36876038mr96387825e9.5.1797234788980;
        Sun, 13 Dec 2026 23:53:08 -0800 (PST)
Received: from [127.0.1.1] ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c20941asm8405100f8f.12.2026.12.13.23.53.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:53:08 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Mon, 14 Dec 2026 10:53:06 +0300
Subject: [PATCH] clk: samsung: exynos850: keep APM RTC PCLK always on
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
Message-Id: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDQAxFryJZG5gZrBavIi40xjatjDJRUcS7d
 7TL9/nvHaAchBXK5IDAq6iMPoJNE6B341+M0kUGZ1xunc2Qhi/ytvtRnw+DYSacrikzXVvEEzW
 2gChPgXvZ7nBV/1mX9sM0XzU4zx+bqH2AegAAAA==
X-Change-ID: 20261214-clk-exynos850-rtc-pclk-40db7202ca17
To: Sam Protsenko <semen.protsenko@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

The APM (ACPM) firmware on Exynos850 reads the RTC tick counter (RTC
CURTICCNT) over APB in its handler for coprocessor MIF requests, i.e.
whenever WLBT, GNSS, CP or CHUB power up. The s3c-rtc driver gates
gout_rtc_pclk after probe, and with the gate off that APB read never
completes: the Cortex-M in the APM stalls without a fault and the SoC is
warm-reset about one second later by the APM watchdog. The firmware is a
consumer the kernel cannot see.

Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
and the APM PMU ALIVE PCLK.

Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
 drivers/clk/samsung/clk-exynos850.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/samsung/clk-exynos850.c b/drivers/clk/samsung/clk-exynos850.c
index ebcdde93bd4..51784eb0e84 100644
--- a/drivers/clk/samsung/clk-exynos850.c
+++ b/drivers/clk/samsung/clk-exynos850.c
@@ -681,8 +681,16 @@ static const struct samsung_gate_clock apm_gate_clks[] __initconst = {
 	GATE(CLK_GOUT_CLKCMU_CHUB_BUS, "gout_clkcmu_chub_bus",
 	     "mout_clkcmu_chub_bus",
 	     CLK_CON_GAT_GATE_CLKCMU_CHUB_BUS, 21, 0, 0),
+	/*
+	 * The ACPM firmware reads the RTC tick counter (CURTICCNT) over APB in
+	 * its handler for coprocessor (WLBT/GNSS/CP/CHUB) MIF requests. rtc-s3c
+	 * gates gout_rtc_pclk after probe; with it off that APB read never
+	 * completes and the Cortex-M in the APM stalls, resetting the SoC about
+	 * one second after any coprocessor power-up. Keep the gate on; the
+	 * firmware is a consumer the kernel cannot see.
+	 */
 	GATE(CLK_GOUT_RTC_PCLK, "gout_rtc_pclk", "dout_apm_bus",
-	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, 0, 0),
+	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, CLK_IS_CRITICAL, 0),
 	GATE(CLK_GOUT_TOP_RTC_PCLK, "gout_top_rtc_pclk", "dout_apm_bus",
 	     CLK_CON_GAT_GOUT_APM_APBIF_TOP_RTC_PCLK, 21, 0, 0),
 	/* TODO: Should be dealt with or enabled in PMIC ACPM driver */

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261214-clk-exynos850-rtc-pclk-40db7202ca17

Best regards,
--  
Adil Hüsrev Tepe <tadilhusrev@gmail.com>

