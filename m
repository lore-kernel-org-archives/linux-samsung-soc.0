Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285644;
	b=IUqKYoKtVYdBST1f5LV685RthCUt1tqaDP0Nyg1Am3sVMncpY5AuHMB3scEjJlkYgpwp
	 ZWXyqR24B9qgsjW106o52pnoYobDPvN0KzURfNnilEDLzC+5ZiCW9DBZpf6VVcKmrtuaP
	 wV+cQm0ytAxZg+zZqe+bcD2KoLx2Dr91iicpTPKX4Lf5O33Nz87aIGFOf5QkCmcZ9GMu6
	 qDQB8Lq1egWGdqb+H+tdbCv350lET0yVQ8j8QSZYpgYd66alQgebwI/BW30P6p89FmvXu
	 Jqxojo78gzseQqoTBWPx3td3iQENHCSvRkYmCg7HFRH63BMkiUmMkegl+fti2aDShUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285644;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V/9kZv1fAwtDjd2LX+OEN1MH96XlfhsOMyHb1QIADKE=;
	b=RHG2DSfAAkvuW8eaOYKt9wwl4GhszGVnvV6E75TFwM6vVF5HM5QZjPl3FATDW/gY015y
	 DTfU5XT70NpKTuXzFI3QiS7MYNGpZqeOWioxj0XgKp+GfrM4TbtM0Ohp3OrknG/RKseAW
	 ZTiHYKVcLQmW//Ss6fLZOEoTR1FLIGsPoAVN5uibF+F4SYvihIYprP1a6tD19/LENjsmQ
	 E3sTHPwJjsxNywFYTajFBdlUd3scQ3k/7pCnjlZWSyM4dhjg6ue5JZ7k3jXXyh4TR57lf
	 zsl24zhVIZ7c0XdS61zSYhK/BSagWUbx/ACjsg6CkXF8uOrX9wzcmtDqebnGzrFZX5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jik7oDbW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA371606A320;
	Sat, 26 Dec 2026 11:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jik7oDbW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285643;
	b=DDRZ8VIVTtw1zvrYsgEMJVYuI8pJDMd18xMjQGTw52U+o6dOjys35fq9ZGq4vXPcBiTa
	 NLKAiKbTzPwXU7KxgauqrBGIGFKmCZ3PA6Vr8HyvSlYxN45bjFksNZ5Q/HZ4sl2ly+snI
	 o6Tqh5SUIYMv66mrdC6qa+RDKet3Egir2RPdXQHJ34pbGpbfVmBdEEH4pG8AYL5FAWAM6
	 51s9ukfCaJ4NuuTdaytJ/VK/aF4n9Zjii+IfpPRmkGqVipcg5ShHQ9zWhJom+IzgZOTmm
	 h0t1euaswcIAzrQYndeLp0/MWs3XUvDy44tZffHogz9YG4n5cK7aBG6Asmsu2IdD0Pg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285643;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V/9kZv1fAwtDjd2LX+OEN1MH96XlfhsOMyHb1QIADKE=;
	b=ie2decsGyku2bwrU4B5UnErx2NwiplWTwFzk5V6zHkt9t7fFNTol8HiiSvCGK0oGLgmr
	 obvWTsrUiCfQG1wlFlHqqjLEEoLqgdHcQFxcG+CNbdbxxetxhskBOYp4gMqzDZY7GEMJ4
	 lu05E/0GWmlok6miHHx8vdarwHP5nmkGeG/ylZ2G9A5LnOZonj9MPio5D0jTkwKySClYv
	 L8UxskeB5D97Rdx5qJOsrRyPWnb085lJozEmdIB1p9iD1u3DiEYCePZ0/fGDz8x5Ltr1g
	 Ki0UDrgrP7W42smoTd73PoaSXGMTIW088t8znBAH7QaC6T3jx7W1aSbAoGs9jkWkn0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 417F01F000DC;
	Sat, 26 Dec 2026 11:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285643;
	bh=V/9kZv1fAwtDjd2LX+OEN1MH96XlfhsOMyHb1QIADKE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jik7oDbWEyksSG8HqZWBVq8CTXPPFu1imK8xMChSc2iScHwQ6A1wm1H3C61NRS9Tg
	 Xt1FL6F7yOdEXKSuWvRSOZRZUX9NDyRHZBtcY18A4Wc1XkD+X2xV4sPlB0kyfjLC7I
	 76RN8/9EUlAi7jVEQuSSHi2vuld9s0Jsvf9S6k+WA5+3KQ0561xBXnybhCaRKHlKxn
	 urBTMfWSydnhrTwUjlc/6JYHIVB22DDEH30GqiKpdGWRAMvtqRfQ3igf0glOD09WoF
	 XazU8pXY5artFTciTkCwfVZPIno37XeYRXUd4TI/wdAsQUe5NCWs04QBsVnVaT5OgL
	 Vk9R5djVbgOww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF2E757C04;
	Sat, 26 Dec 2026 11:47:22 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:47:21 +0000
Subject: [PATCH 2/2] clk: samsung: exynos7: Save AUD_PLL_CON1 across
 suspend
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
Message-Id: <20261226-clk-samsung-pll1460x-v1-2-b337082de12b@gmail.com>
References: <20261226-clk-samsung-pll1460x-v1-0-b337082de12b@gmail.com>
In-Reply-To: <20261226-clk-samsung-pll1460x-v1-0-b337082de12b@gmail.com>
To: peter.griffin@linaro.org, bmasney+clk@redhat.com, sboyd@kernel.org, 
 krzk@kernel.org, s.nawrocki@samsung.com, jbrunet+clk@baylibre.com, 
 cw00.choi@samsung.com
Cc: linux-clk@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285640; l=1413;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=WBGRy37NA6XOzErUhW07NWeX2AdI3zJFbTS53LPAEgc=;
 b=LQK08vOKxIdBFWn701bCY67ds5RxLvnFy+I6UP55P1AptqOYuKbfoWIJzsmEZ0R0AkaVH3HJ0
 W1Yfwx/pJY9BC7YzBJm8uWJUF34VEp+nARWbQfsj1SV2c7oC43XZjqK
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Exynos7 AUD_PLL uses the pll_1460x fractional PLL type, storing its
16-bit fractional K divider in AUD_PLL_CON1 (0x0144). topc_clk_regs[]
saves AUD_PLL_LOCK and AUD_PLL_CON0 across suspend, but omits
AUD_PLL_CON1.

Add AUD_PLL_CON1 immediately before AUD_PLL_CON0 in topc_clk_regs[],
so samsung_clk_restore() writes the fractional KDIV value before
AUD_PLL_CON0 re-enables the PLL. Register coverage matches
clk-exynos5433.c and Samsung's universal7420 vendor driver
(drivers/clk/samsung/clk-exynos7420.c:579-580).

Compile-tested only; suspend/resume of AUD_PLL_CON1 has not been tested
on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index fe0fa5b..2ef04a9 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -20,6 +20,7 @@
 #define BUS1_DPLL_CON0		0x0120
 #define MFC_PLL_CON0		0x0130
 #define AUD_PLL_CON0		0x0140
+#define AUD_PLL_CON1		0x0144
 #define MUX_SEL_TOPC0		0x0200
 #define MUX_SEL_TOPC1		0x0204
 #define MUX_SEL_TOPC2		0x0208
@@ -74,6 +75,7 @@ static const unsigned long topc_clk_regs[] __initconst = {
 	BUS0_PLL_CON0,
 	BUS1_DPLL_CON0,
 	MFC_PLL_CON0,
+	AUD_PLL_CON1,
 	AUD_PLL_CON0,
 	MUX_SEL_TOPC0,
 	MUX_SEL_TOPC1,

-- 
2.98.0


