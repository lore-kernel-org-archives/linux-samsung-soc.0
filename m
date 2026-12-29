Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570618;
	b=shX5ql2wzk5FoKPGjm8ldBsiNcwV0b/XGB33pYC1sWYDcTtnrpghQQNsBbSNizCdrHp7
	 +8EkzI7Kfvexghh3UNe+WjRPUOqSH6OMouoE0i3UfF7milLqlxYZXYNn86VsGh3fF7ydz
	 EnBIWuiYoLEQKVPKsqjfWPzQlsYZzsRRlB7dr42ZW98MaZF+U9QTLEvTmY4H97HDk329I
	 sKBTvHBkwq0MkOJsrw1hXg8zMNBD8RNJgDWLSmWQ8NfcwiIKNSMaqLIEIUTvpvaGkfOSx
	 c4AglY8C44yYgQl3n2MK50VRG4q/HIUvb4/IK7d5Z75PQ+8ZtyZ2EIzC/DYjVt4MY1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570618;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=K2XESg6lMfAGNEYTJPxBplpMlWjiMdNx6D+o+eLn1PA=;
	b=B/+fzp8IYqhBL+KsynaL8xLQKbtC9uyNISxi+Tkclij1gnDmDWc1+AIfuxl0ylsxJiMF
	 TUJ4Sr8KSomavGgU4J/rCASrrJXnM428L33XxUHf12xpaxyfpvUQfJwJgWJybJ8ZfCxr+
	 YjrqbfxrQ1/8EeMqxWajmRM8wddZw6t96LsWvWBNeVX9a+FfXpuuBjKTNUE1nblwICuq+
	 ssXie2y15e9GjJAR9vnbTKoEFUKQSFDADjaEm7VSNRO+3q//u9E7WWaxGwjIdWdmLlVCX
	 R4ni0bcCBzWirRKH+0nEOcf1sQFbM99pgf1Z675Slah/aavDC7ftdGyiVxGMjsNUQOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vUlki0bU;
	arc=none smtp.remote-ip=95.215.58.29
Received: from out-29.mta1.migadu.com (out-29.mta1.migadu.com [95.215.58.29])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839E9606A689
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 18:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839E9606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vUlki0bU
X-Envelope-To: linux-samsung-soc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nGiO2Os+1yKYKBlGJ1+0h7H6hcnwda3L26BpKtBnB/s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798570614; v=1; x=1799175414;
 b=vUlki0bUvr2pplCNIYHddOCgTef7EinY/uvkNqAhEVxlSMvQxNYXGE+i/s8h1jWShVWLBcRm
 c2CClZDcQ+ufRl4lzsaD6ZgIf98G3SGj7EoJtrjRDj5aaDII985dAkFfl4EKrOvyIKptWWPS9JB
 6T7LYLV/f8Na39sRb5Ms62iA=
X-Envelope-To: linux-samsung-soc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a0a06d430898ade0;
	Tue, 29 Dec 2026 18:56:54 +0000
X-Mizu-Trace-ID: a0a06d430898ade0
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: [PATCH] clk: samsung: Skip root clock gating when no register is defined
Date: Tue, 29 Dec 2026 19:56:52 +0100
Message-ID: <20261229185652.1949184-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Samsung clock code looks up the system registers for every CMU that
uses automatic gating. GS101 CMU_TOP has no root clock gating register and
no samsung,sysreg property, so the lookup fails and warns.

Skip the lookup and the writes when the root clock gating offset is zero.
This also skips the memory clock register, but all CMUs that have one also
have a root clock gating register.

Fixes: eaf9206bf3d6 ("clk: samsung: gs101: Enable auto_clock_gate mode for each gs101 CMU")
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
 drivers/clk/samsung/clk.c | 2 +-
 drivers/clk/samsung/clk.h | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/samsung/clk.c b/drivers/clk/samsung/clk.c
index a3b251fb6fcb..db7ea28e2685 100644
--- a/drivers/clk/samsung/clk.c
+++ b/drivers/clk/samsung/clk.c
@@ -498,7 +498,7 @@ void samsung_en_dyn_root_clk_gating(struct device_node *np,
 				    const struct samsung_cmu_info *cmu,
 				    bool cmu_has_pm)
 {
-	if (!ctx->auto_clock_gate)
+	if (!ctx->auto_clock_gate || !ctx->drcg_offset)
 		return;
 
 	ctx->sysreg = syscon_regmap_lookup_by_phandle(np, "samsung,sysreg");
diff --git a/drivers/clk/samsung/clk.h b/drivers/clk/samsung/clk.h
index 3b8d51e9b73c..1aff78de2dd5 100644
--- a/drivers/clk/samsung/clk.h
+++ b/drivers/clk/samsung/clk.h
@@ -25,7 +25,7 @@
  * @auto_clock_gate: enable auto clk mode for all clocks in clock-provider
  * @gate_dbg_offset: gate debug reg offset. Used for all gates in auto clk mode
  * @option_offset: option reg offset. Enables auto mode for clock-provider
- * @drcg_offset: dynamic root clk gate enable register offset in sysreg
+ * @drcg_offset: dynamic root clock gating register offset, or 0 if absent
  * @memclk_offset: memclk enable register offset in sysreg
  * @clk_data: holds clock related data like clk_hw* and number of clocks
  */
@@ -358,7 +358,7 @@ struct samsung_clock_reg_cache {
  * @auto_clock_gate: enable auto clock mode for all components in CMU
  * @gate_dbg_offset: gate debug reg offset. Used by all gates in auto clk mode
  * @option_offset: option reg offset. Enables auto clk mode for entire CMU
- * @drcg_offset: dynamic root clk gate enable register offset in sysreg
+ * @drcg_offset: dynamic root clock gating register offset, or 0 if absent
  * @memclk_offset: memclk enable register offset in sysreg
  */
 struct samsung_cmu_info {
-- 
2.56.1

