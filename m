Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285692;
	b=No3UwYqP3CoD8f2j8zMBPvQ7bwD1jiTs2ZTcGtWZ5cn6SjIgZEuq1k7bNK1u+qEBxeXr
	 8QgJKizTYMHxop7wDPPpyc0Ddf5v3bQ+tGGKxHebhkRJEsI3AOUxLNYLu0vGccaHBC8UG
	 d8PgA32a37rgmAEO/m60fmwAOfLAM1VMlLdJ9L1l8wqD9lCT4qQXgULE+w4ZxkNM1MpNN
	 lQCypBiVu5DVtIw2R5TXbNWwxKEh4dZgqWUG/IgDs2a63JyxcYE14nuuabHXNfen+oVXf
	 4q56X2Mt4fQ/StIWfBvRzCFB6ZzDcIMwmTGaapzWuQd6jI/72ovnM7DwdgUZNLM8vrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285692;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yzTDQ0dUKlYSKBIGei5mSbWMEsgt9TLJa20P2drJDhI=;
	b=Ofu5U6j5yAriMQ1bJt9/JCFuJBiu7bu19FrjPbEn7vq0QQg8FKywx+Oz9T+hvpXqDADU
	 0FXfhAUJOx7zeq/lEHAxgOCbA9bVW+YZ8F6sRsDCCFuVX0kDumqOpjExrTqKFfarJeFoN
	 XLvzdZ25BE7daDZW+YqOmBFcsow/yW5J6V6ST8IZ6U1u1udzU1bIWd8GoFB7+wMtDfHDV
	 YpQKwuAMCzUb1AJyDTGhZJ0Dh6NahkrtvBcDIut8rjXhmPY7/z+uXCSyXwRlfiash+3Vu
	 v6DnTsjlcK037q4lWg401JO4e/Iv5LF/VEFFNpRo9vzBchZrAIMCBib1vVS2voRb3rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIQuu4tj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65322606A31A;
	Sat, 26 Dec 2026 11:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIQuu4tj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285692;
	b=AV/X6rL2K2+DlXwv0w2ZOIsjKPwZiU/bSwulImDnakjrWLhwH4NseMWgT783zrjgmzQn
	 6RdfrCSbXJjEyVECR9DoRyPhujarwrvcPT7y8lmtWWHFubeBK047ekdSaCAQLRShYAIL4
	 p2D1nlC52tmRfrzqW75rtCW/wT+BRkEtr1L6fYSKDHMD4tM/zdckh7DKKoVPDK/Nh/4Wt
	 lcMP42cdpPxUlB/Tq2ZZJcvmpC73IevoXmsCb9UbJGkf/u//OBF9hLZxRhVUFJk61Q1vn
	 2zzvMRvvYMouVhJKc8lg6C+EhPHt/YPwVhV/eBz+NV7/tjg4dnjcTITtlxAoGJ9RxUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285692;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yzTDQ0dUKlYSKBIGei5mSbWMEsgt9TLJa20P2drJDhI=;
	b=HtMi+2Bx96ZT6S8jjE5tc97jh2DtkDbQLvXlmlZZdUb3PqpFeKGOknXcL8WP9DRJhhQM
	 T77plHWEXXcEEm0SN/fII+SxLgoxD5mgUwr3dkxegStNDMH1xGoTU02AwCBLwNGJwHLKk
	 QgzdPWLNIBk5uo95JdmdROs6moYjLjczAEkZCB56al/HAfTN5ylW0l+oDVb2J850yqb2s
	 +Kd5S7ey1onYVjxLcy37u636dU98PqPXzY+lTESPh6bDX2eD1vQMD0zb7htCcPMAlomkH
	 2aCPtfXXwmtkgVvOQu/klKYfzWeYaxlwMFzZ73QW11sFl+1odz1O/c9umutz8loZnWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AEE261F000D9;
	Sat, 26 Dec 2026 11:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285692;
	bh=yzTDQ0dUKlYSKBIGei5mSbWMEsgt9TLJa20P2drJDhI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TIQuu4tjtqnANCnh+Bu3NCinPrbOso197XsCgqMxmLxhd2Ca4svepkqm1786BFZP+
	 vYahYOry/bX2fFs3eASc6MjGstN5qFIK7/dhd/d51+LhDY1nJuwoyFc81UfU7EiT3W
	 bq1sIapuHvcGpVxtlICLEGgVS3XAQoHyyE2IIeX/1dGb4mp7ptlld0uRk7cVThT5lP
	 3Yndr3l6C57PjYdPX6jm2Z6itXpQsnq09gDEL+YcbSzUOSuYroYmgrQzLNevEvh1v9
	 QgZnqbDyabAxXIfHZRR4OsM4B9At2lnpJP8c60d15NowZwcmFSO/V7oBeMsJ376xmz
	 ueoUwKP1u+LWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B43557BE6;
	Sat, 26 Dec 2026 11:48:11 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:10 +0000
Subject: [PATCH] clk: samsung: Fix 1000x timeout inflation in
 samsung_pll_lock_wait()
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
Message-Id: <20261226-clk-samsung-pll-lock-timeout-v1-1-7a9036e8666c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2OWw6DIBQFt2Lud0kUUaxbafyAy9VSH1jApolx7
 6W1n5NM5pwdAnlLAdpsB08vG6xbEhSXDPCuloGYNYmB57wuOK8ZTiMLag7bMrB1mtjkcGTRzuS
 2yBqBHMtrharRkBKrp96+f/lbd3LY9IMwfpt/w9NzS7vx1ECrQAzdPNvYZjlyjZKk7Bsl0oHK1
 EaVUuWiSdSTNEZo4gK64/gARShtJ8wAAAA=
X-Change-ID: 20261226-clk-samsung-pll-lock-timeout-84c2c395ca8b
To: s.nawrocki@samsung.com, peter.griffin@linaro.org, cw00.choi@samsung.com, 
 jbrunet+clk@baylibre.com, krzk@kernel.org, bmasney+clk@redhat.com, 
 sboyd@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285689; l=2829;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=PCr4opLN4GFUx1j6K/xaYNm56zdfB1chWw0BySGdSH0=;
 b=y3YoYKWzPmIn3G2fjqUwgoh1HTPsNrhPQfetKA8ELwiWHrh30DWv3dbDgJTmkE6oBulRrwZF4
 Xkdb01hWKbQC9IonRRg/8TehKqOvZjQdb4HKzCI/cFJPkDL4ZKDmw1C
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

samsung_pll_lock_wait() calls readl_relaxed_poll_timeout_atomic() with
delay_us = 0 and timeout_us = PLL_TIMEOUT_LOOPS (20000).

In include/linux/iopoll.h, poll_timeout_us_atomic() initializes
__left_ns = timeout_us * NSEC_PER_USEC (20,000,000). When delay_us is
zero, the udelay() branch is skipped and each loop iteration only
decrements __left_ns by 1 rather than NSEC_PER_USEC. Because
__expired = __timeout_us && __left_ns < 0 is evaluated before each read
and checked after it, a PLL that fails to lock causes 20,000,002 MMIO
reads (~8-30 seconds of atomic spinning given the 0.4-1.5 us single-read
range documented in the comment) instead of the intended 20,000
iterations (~8-30 ms derived from that range).

Replace the misleading readl_relaxed_poll_timeout_atomic() call with an
explicit bounded loop of PLL_TIMEOUT_LOOPS iterations using
readl_relaxed() and cpu_relax(), returning -ETIMEDOUT on expiry, and
drop the now-unused <linux/iopoll.h> include.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
clk: samsung: Fix 1000x timeout inflation in samsung_pll_lock_wait()
---
 drivers/clk/samsung/clk-pll.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/clk/samsung/clk-pll.c b/drivers/clk/samsung/clk-pll.c
index 3d837bd..85793ac 100644
--- a/drivers/clk/samsung/clk-pll.c
+++ b/drivers/clk/samsung/clk-pll.c
@@ -8,8 +8,8 @@
 
 #include <linux/errno.h>
 #include <linux/hrtimer.h>
-#include <linux/iopoll.h>
 #include <linux/delay.h>
+#include <linux/processor.h>
 #include <linux/slab.h>
 #include <linux/clk-provider.h>
 #include <linux/io.h>
@@ -73,8 +73,7 @@ static int samsung_pll_determine_rate(struct clk_hw *hw,
 static int samsung_pll_lock_wait(struct samsung_clk_pll *pll,
 				 unsigned int reg_mask)
 {
-	int ret;
-	u32 val;
+	unsigned int loops = PLL_TIMEOUT_LOOPS;
 
 	/*
 	 * This function might be called when the timekeeping API can't be used
@@ -88,13 +87,15 @@ static int samsung_pll_lock_wait(struct samsung_clk_pll *pll,
 	 * register read time was usually in range 0.4...1.5 us, never less than
 	 * 0.4 us.
 	 */
-	ret = readl_relaxed_poll_timeout_atomic(pll->con_reg, val,
-						val & reg_mask, 0,
-						PLL_TIMEOUT_LOOPS);
-	if (ret < 0)
-		pr_err("Could not lock PLL %s\n", clk_hw_get_name(&pll->hw));
+	while (loops--) {
+		if (readl_relaxed(pll->con_reg) & reg_mask)
+			return 0;
+		cpu_relax();
+	}
+
+	pr_err("Could not lock PLL %s\n", clk_hw_get_name(&pll->hw));
 
-	return ret;
+	return -ETIMEDOUT;
 }
 
 static int samsung_pll3xxx_enable(struct clk_hw *hw)

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261226-clk-samsung-pll-lock-timeout-84c2c395ca8b

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


