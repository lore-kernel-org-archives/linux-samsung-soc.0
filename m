Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859644;
	b=Flky0P0mi9NL5Y5RO2+Gz2UEYJbzYgpz+e99Vv3A0MD/+abo3+5Zd20dNkopbz/yiRxN
	 La/SM8CffftSa9jtYqNDmAl/YEk/JRr4a3fbsYFW+ETSv93Nc0mCoQsARrJ7ElNEi2bEI
	 fs2/m41Y7CtrBtohIb23Nlz2wrsbNZ8nj6VYlDXDH+j8146y+1Q1U0cpKY4NoDfEFat4S
	 +NFqc/a7Ty02jqSQfb5QI1IHvQU/0dm4XlouUqr9NqNzPJLPc+XiPjNGeQufm5jJxYoT0
	 JhO8qQaRIlhMK0O5Lilib480o9KJwIpQY1Bl4waCWZDEKmzE0iv2BmqbbH2+SOA9ENA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859644;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=brk/e893SiDwBJ1U20f5qsWz3iyC2iu7YqJhKS6bfkc=;
	b=Ec12R7OYZpLcGX1mAmmupwWes+KTk0W1D438RuXYgFkzvIb1b6fTigB0khczyAbc+em/
	 5Z8XXJs/o0DHQXv4NcWsXg12YDKvdG8ew4SDcSnhiv9gYEB+SZKFLCa2XCo+EifVf23vy
	 KIhB9FdFHlWft8i8mAQJ76b0ECwhlREJ76FoujRgPAlaDTDguREslIrjJFn96OEEoeYuf
	 kVUDIv6yjyMF37kv8XW+aZpCxOh9G0ZbWOVNeoxLksiaLL0nSG4LqvgTOkVMJUWounPST
	 yVjCXoEUurtGBumT+QhVvOTvglIcvQt9SGox7j1+2D4HeS0nXfISSOlw/HAW5PcOapQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=My2TxUFe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFFB606A683;
	Mon, 21 Dec 2026 13:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=My2TxUFe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859643;
	b=HNdkbJE5WmupyZ+PQ2pRhovf5c4lKCs8XcrB8gvKVzNE8Hxna5rfeEUlNr/5FbxqHxk3
	 i4ebWfts9TEOqN+yPBye1ztzjF1M97xFJeq415Cw49iLYdjHgrrVQYD1vmhbaacbL6eUy
	 Qx/zhzEOblKNZ/GeFh/6YVPCihpOAWzJWKIUmFj1XIB6ezg8gGYGunB3cVK4HEFOB/j3T
	 rqJeebhr0bbiAgmwYKrKhlLRXGk0oIQ1C7PSomTpzRMsonjr6qEmC7dDYlGHe9849YSFr
	 ks8oWO3X1daWF5l0T5R56vrGe0wzmCBh5TQqcSGFSHEWT10CRmFbrFU6id9dZ8FkDKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859643;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=brk/e893SiDwBJ1U20f5qsWz3iyC2iu7YqJhKS6bfkc=;
	b=03qairvaVKPTIJ8EIzr7RJm5TrJqINM+SrwigFhKkz6VOAYj8+AjGZ4SqRrH8O9fyE/Z
	 EFDUYQLqRN3rGPo3gdJZGx2rlZJhaBdiB9TD/0Mte9jlTZl6R9BSIahSjwS18s7bpG1tD
	 T8jjvESejobKgymrqF6EjMmwEG/3cBUTjS0RWEzpw0aAhtKWVtT4prwTGNoEGnOcaFGVP
	 XTVh1sm5LhAfIddrFONZFMhP7E6VsdSiEzGEq8qqcbeByhguaS3RbpUdRM7bQH9+BcsvN
	 8OUg52F/iDJ8hmEteCsbFXM9Vcf1t7SPnGfz2nzf4E+WThAu0Qw4o3hi+wl/3TmXDUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0067E1F000DD;
	Mon, 21 Dec 2026 13:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859643;
	bh=brk/e893SiDwBJ1U20f5qsWz3iyC2iu7YqJhKS6bfkc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=My2TxUFe0unW1lVXLO+LQrJfWuuXQ/e/PlrpZBCybNvEJcy4DjSdbVFVMKy0mpvr4
	 B7oQso7TBcxaoJ2XJ/rwA0VnNsO7bQNs+AdBeoTi275sSX6SRss0CHl/fslbbctrAI
	 yp9DbZfy4rOlzF+0OAFSOZOHZuovZ8KrM5+2MMaA5F7PjYJIed3FP5Wi5wbkoePWIw
	 9m0B0tYmqSW8PqFioU33SvutP+kP6tn3DSwEAY03a0O357jp6l0ZjTJPMQZDq062Kq
	 xzlwADBb57of+9CICMNT17N3nkAOh+u8NgTHDqV61uShEyLDLS/vUAo7hG64+6iYdI
	 RQuK6+OFSdLuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 814A156276;
	Mon, 21 Dec 2026 13:27:22 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:27:21 +0000
Subject: [PATCH v4 2/4] clk: samsung: exynos7: Keep the PERIS bus clock
 enabled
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
Message-Id: <20261221-clk-exynos7-peric-mct-aud-v4-2-9de60e4c7917@gmail.com>
References: <20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com>
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com>
To: bmasney+clk@redhat.com, s.nawrocki@samsung.com, 
 jbrunet+clk@baylibre.com, krzk@kernel.org, conor+dt@kernel.org, 
 sboyd@kernel.org, cw00.choi@samsung.com, robh@kernel.org, 
 peter.griffin@linaro.org
Cc: linux-samsung-soc@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859639; l=1669;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=SR/38r+VotyszICo9dmIQTYxK6HrWj7lgnAlyVs7ETc=;
 b=eTs2IGAmSX59ZhkCE4/ZahaBPlkBvBErSSQWOnXqu6jlGKHlSvwoQweNwVJttJNyHDh4iQhrt
 VQiE2hSryI9CxYQVL1uW20n/I22C8eYF1cZ4ZUBq+YFh81P3pw8nkip
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The TOPC gate feeding the PERIS user mux can be disabled when the
last peripheral clock is released. If the mux selects this input,
subsequent accesses to the CMU registers can hang. The gate can
also be disabled during unused clock cleanup.

Mark aclk_peris_66 critical and save its enable register across
suspend. This also protects boards using the original PERIS clocks
without any MCT consumer.

Fixes: 2cbb51574557 ("clk: samsung: exynos7: Adds missing clocks gates of CMU_TOPC")
Fixes: 6ce0f5cf11a1 ("clk: samsung: exynos7: Correct CMU_PERIS clocks names")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index cea010e..cd86196 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -95,6 +95,7 @@ static const unsigned long topc_clk_regs[] __initconst = {
 	DIV_TOPC0,
 	DIV_TOPC1,
 	DIV_TOPC3,
+	ENABLE_ACLK_TOPC1,
 };
 
 static const struct samsung_mux_clock topc_mux_clks[] __initconst = {
@@ -159,8 +160,9 @@ static const struct samsung_gate_clock topc_gate_clks[] __initconst = {
 	GATE(ACLK_MSCL_532, "aclk_mscl_532", "dout_aclk_mscl_532",
 		ENABLE_ACLK_TOPC1, 20, 0, 0),
 
+	/* Keep the PERIS register bus accessible after the last user. */
 	GATE(ACLK_PERIS_66, "aclk_peris_66", "dout_aclk_peris_66",
-		ENABLE_ACLK_TOPC1, 24, 0, 0),
+		ENABLE_ACLK_TOPC1, 24, CLK_IS_CRITICAL, 0),
 
 	GATE(SCLK_AUD_PLL, "sclk_aud_pll", "dout_sclk_aud_pll",
 		ENABLE_SCLK_TOPC1, 20, 0, 0),

-- 
2.56.1


