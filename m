Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118229;
	b=M1pANkLNoxLbqhX8uPLrfyjkUDhA7c/duK4t2Ccm5avBSuM7ROdt0JVDw48PY9i+nk+8
	 g9+siEWL6RWmDlTpcS93/XMvf3h6LXbGoP1tAiEAS4oQoRbAjUr/HZvDU7imIpw+HTIXR
	 9bCAix86+CPknFhff6Bo1Rctm5H6YBvVIaKDqiwrl758OssvZWnY8mxvC2TdKX6LGoHlK
	 cKgkm36WZMQhqA+3/GBXh/xXE/CiuLFCkvACcK1HLtyWEvfwTdu/6xZq2XtPW29/KtDtB
	 5w0pYFTwoRhawvANq6wt0NcyVmLew40u9jg8Pc5hfByZtoNmEjPM8W9u3n3oPoAAlhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=fKtJ9wcD3EuR/viX+jfB5xGOpmt0YI205nPgAomelRo=;
	b=xsIGkD8//PNPH54wASYvGxhh5L/9qV3KNHHQTXlVCCDWyIg8r7mwjVrlcKw3Xtei6yLC
	 /m10BV5YeKJa41piCRTqiIcl9Nzy5pGonpHZtSfKIE7FRR/IgqmiDUDu8yQb3W8eFi0U4
	 4sEZzNGGXE5Po8AEyyHZKAK/5JbwMwHbHo7WsfJU7YvXgBnNjL8WlzG+jeEZKlpWaXJKb
	 eWGzjZFQB1+VQTOD35i5UEu8+o1yL1xckUhwdktwYajRhwkZUPL7CVU+WlPeZUS9eJSbC
	 tPb9fz0BLjkWtLIIRlfx23WfnBCB8NA0LfQdovbHgCL2F4KsAn5+nV9cXSSCX5Vj4LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEWZey7M;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431C1606A322
	for <linux-samsung-soc@vger.kernel.org>; Thu, 24 Dec 2026 13:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oEWZey7M
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c56bf0629c1so503431466b.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 24 Dec 2026 05:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798118226; x=1798723026; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fKtJ9wcD3EuR/viX+jfB5xGOpmt0YI205nPgAomelRo=;
        b=oEWZey7MpQxSqTbjSSTve9cObh5bxeHWSoJwDm3+kNNFBTil+k+IB4LipKuQNzyFvR
         4LKmTOvdFqyQzc9tYhHT9XZjAbjAE43mMSAPyGPAdO8bxOa5bXvau7PnIe6SnAiVe3Dv
         8Fw0gdHOVnXg6GW9/gxWORBxUKKI2mixb5UWFtSqre7PFhOwMQf0HIj69c13RVCvibIL
         iPOabQ4oImF8YpjkKuB+yOi2JrNSFzd0gs9yzqezjhea/dULG+BFhKXUGMwbtkIkFA4h
         ZTJ5GhO0Yl+H/cBJLqz9BKNdyhUSmJ5l5H9wpLXq7hG9r6VmjagEFO4GnZP531EF8ysL
         miUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118226; x=1798723026;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fKtJ9wcD3EuR/viX+jfB5xGOpmt0YI205nPgAomelRo=;
        b=xuVGJDTrQB/LatMlCfBiYo0ORE83+2MqDvp9/VsEchWUWiDslgl+xa+DCL5bInyU4Q
         N3LVq3khAW81q28Cb0nqdIG2VNStxrQLKIfjBUS2oYC5/8nWwXxCFaoV90AaFPUcffAv
         3hEgVwiGlyGbnRuy2KPvtaxDygHp9rGcWtWeGQqnUxWcLnXh74jC5e0oPtLU527sHkzx
         jSUzqe+zBwthkM3WqiWQ6XPrfD4BtfVfKbDTxPoorFUq2pS34R6IRKzXuUUikYS8YdP/
         RfcKXVfrzBs/8m7vWuDar0yh7aAOj08FMJ0wS9xrggy8pzhuTP4ULs61WDhnG8eJsS5p
         V98A==
X-Forwarded-Encrypted: i=1; AL+hErHYndykll8FD9zZ9ZcDO9/PeK5Y4MGLVJT4NqM+KEtK12M8FnvUFHTMCUmGVn2t5GsKSFLO0Kzg0QI8N8qkQlAlZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHZFq4CSOA0qwVl0KOrffu8tP4dXvA6GxMr52KtMFmRB3C1PGBO
	eQ//twzGllh0zu5ttpPMSQrAFzujlX+s/bifZLof52Ut06DPOKmALF2/
X-Gm-Gg: AZFdTZdN0KGq3sM8W+s6II+Gx45C0bJ1vlnlQaxIphd531k9lYkPW4IV6jybpTpibtX
	JhN0uHiyaFYroxIkqq/sbnbS3zlkqLUXs1Ad/5mBSrKYGK3GDzE7Uxd9q3aV356YiO+TXqXnQWq
	duom5w93rlJcTihh56Ry526Aaq1wrnRCMutVC1gV5LdehU3GvlWtdCmXM+4rkXaNvb5++bYh7Qu
	ALqzndFo79zYd+Euda7BFnZF3qzjc40iaSkRhPe7yWk9VRWlqKvsHzE4paV9xkskdce8i8dQo4l
	mTGP6642uNFRmgXfppM8ueB10uMWn5hiL5bPq4vJcHtTCeWS6QPANUZZ4wdEh0ceHqBEDGFgOm8
	UCYQJn8oL79q5pxA8AmuG1/v2rOGViIzHaJRVOcI5C+R5RkpBNzFA1KYFhlfyr/c697NlsU8LZk
	X2UCnp9hLiLbgJL3nNhEsshePkSkG+mJz744uak4chbBjvzr0ALqce8TYPRIZ1LSLRRWg3ZbF1b
	FHJ2CKlS09ZsQeFRr5IN7wg/xVVqwWqy702QbSeg5Kbh81Bv4JMFGwks4CkKsc0zIeBgif6cjAE
	F/4JNsbb8snbN9TZVhYKXhj1F49Zf//AKyI7S967mlxsEmn19/kT8svhU0E2zBc1sfnT9gFjfZp
	U
X-Received: by 2002:a17:907:3e85:b0:c59:b221:e1ed with SMTP id a640c23a62f3a-c59e126d823mr690074866b.10.1798118226210;
        Thu, 24 Dec 2026 05:17:06 -0800 (PST)
Received: from [127.0.1.1] ([195.155.170.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3168sm432640166b.35.2026.12.24.05.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:17:05 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Thu, 24 Dec 2026 16:17:02 +0300
Subject: [PATCH v3] clk: samsung: exynos850: keep APM RTC PCLK always on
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
Message-Id: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNwRKCIBRFf6VhHQ0ghrXqP5oWgE+lVBwwRsfx3
 wPbuGlanjf3nbMgD86AR9fDghwE443tI2THA9KN7GvApoyMGGFnyijHun1hmObe+iIn2I0aD+n
 ESalEHGlJBYrPg4PKTJv4/viyf6sn6DHZ0qIxfrRu3sqBpt3fSKCY4gqYziueCcngVnfStCdtO
 5Qige014qeGRQ0R9MJVSagqyF6zrusHHxifbBUBAAA=
X-Change-ID: 20261214-clk-exynos850-rtc-pclk-40db7202ca17
To: Sam Protsenko <joe.skb7@gmail.com>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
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

gout_rtc_pclk has a consumer the kernel cannot see: the APM (ACPM)
firmware. In the handler it runs for a coprocessor MIF/power request --
i.e. whenever WLBT, GNSS, CP or CHUB powers up -- the APM reads the RTC
tick counter (RTC CURTICCNT) over APB before it issues the PMU grant.
(The APM emits no log over any channel, so this was found by tracing the
firmware image statically, not from a device-side report.)

The s3c-rtc driver gates gout_rtc_pclk after probe. With the gate off
that APB read never completes, the APM microcontroller stalls with no
fault reported, and the SoC warm-resets roughly one second after any
coprocessor power-up -- deterministically.

Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
and the APM PMU ALIVE PCLK; holding the gate on removes the reset.

Fixes: 579839a918d7 ("clk: samsung: exynos850: Implement CMU_APM domain")
Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
On Exynos850 gout_rtc_pclk has a consumer the kernel cannot see: the APM
(ACPM) firmware reads the RTC tick counter (CURTICCNT) over APB in its
handler for coprocessor power-up requests. Once rtc-s3c gates the clock
that read never completes, the APM stalls, and the SoC warm-resets about
a second later. Mark the gate CLK_IS_CRITICAL so it is never turned off.

This is a single-patch resend addressing Alexey Klimov's review of v1.
---
Changes in v3:
- Expand the commit message with the ACPM firmware trace Alexey Klimov
  asked for: the APM reads RTC CURTICCNT over APB before it issues the
  PMU grant on a coprocessor power-up, found by tracing the firmware
  image statically (the APM emits no log). Drop the "APM watchdog"
  attribution for the reset, which is inferred rather than measured.
- Add a Fixes: tag for commit 579839a918d7 ("clk: samsung: exynos850:
  Implement CMU_APM domain"), which introduced the gated gout_rtc_pclk.
- No code change from v2.
- Link to v2: https://patch.msgid.link/20261217-clk-exynos850-rtc-pclk-v2-1-07194bd01b80@gmail.com

Changes in v2:
- Drop the "Cortex-M" description of the APM core; I could not confirm it
  from public documentation, so the comment and commit message now just
  say "the APM microcontroller". No functional change.
- Link to v1: https://patch.msgid.link/20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com
---
 drivers/clk/samsung/clk-exynos850.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/samsung/clk-exynos850.c b/drivers/clk/samsung/clk-exynos850.c
index ebcdde93bd4..a97098a1331 100644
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
+	 * completes and the APM microcontroller stalls, resetting the SoC about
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

