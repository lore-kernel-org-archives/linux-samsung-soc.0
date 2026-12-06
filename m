Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524946;
	b=mYLxoxKg6wPt67Lw5SRJHVOlfwlPhkJH1NLSEYJRtov4nAMR/xEPB31KkphGE0d3jr3K
	 837TMQbjcfTRBXo3uq3mV0uEmFYPDzZd8koS5NMrRoecw7tBWFTwa7v15C5RBv/R8D5QA
	 89W2fkeM2ZCQ0HhvcqCdyFR8lPqoh6Z0862P6XJMe66nJC/V//nPhQXml86d8W/jNGYCc
	 Q/6xw/vFfYtzkne9nIRMC11quZCXdng1IK8Oyb3b5hvrZa0c82YpMnNzfMWLgJxBbONeB
	 XqIkd7TvdGpnKK0uGn8slXB3oVckG3b7f3OVcudSeijYF1+ximDdgIbItkuvGgxWw3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=nvmAOExIJRZ0t7ZhnIEr4X6DCf7pbc7CSw9hSov42Rw=;
	b=GgwTZ8hIxQ4J2n5aumFA/PZaMfv3LGx+eldGmdks7mlBPy7P6FoH3Ocli3Ep8+1BPYso
	 Hp4Fhbmv+le/RHAaH4InU5TOky66mWUCrNSw2W+lM6oKw8uPv2FDwY4w1l+0gNyMks20N
	 5FrJMOIsw/Kv/f8aKuPTZBHfjs+tOH7TeUb0QLkBM19oCRzOaBfb9gzrQhLl6SlTgicU0
	 a3HnSj7XDmsEvwoAUeiFT1zHJCCZ5iB6ECX6B6iHiZY7Bs351ubLktAEFS/UihS1FZ9Pb
	 dsM3+Yy3kJ2tlYRZ1A9//5rbeBdBRSLRobWK24ZwK4tO7ApqFdJsLRM8v7Wa4FHtLAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hFxZbaVB;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CDC606A321
	for <linux-samsung-soc@vger.kernel.org>; Sun,  6 Dec 2026 02:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65CDC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hFxZbaVB
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so17080495e9.3
        for <linux-samsung-soc@vger.kernel.org>; Sat, 05 Dec 2026 18:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796524944; x=1797129744; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nvmAOExIJRZ0t7ZhnIEr4X6DCf7pbc7CSw9hSov42Rw=;
        b=hFxZbaVBpMp0vnmYRASlCimdgQuyCKhvD3keFpoYE0if+5Pj9fHD4jEPPFQ5g85tpJ
         ywjSYx1d/aZswm28E2kRXZyTWU2UrEX5lIeT4KMfWfzXwOO7094evJ1IXSvGmk9qmaw1
         hKHwHaQffJE+lPD+X35CAkKUBsIIlPRmh192Fh/YJyY/2FwJK18IqYK31hUWfZbB7Xgd
         ZSI64MHVGXvqrWjx20oXG1Yln0wctR9kY/brBEsfZSlF8oanE3fMOpGklOcO7o62fZZP
         VdbUtBW8Ehp7vFNGRe4eEpzegbhJH5sOwCcALpm3JFD7qy5+j23s/4wj8mcbgNDPnMU6
         vKKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524944; x=1797129744;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nvmAOExIJRZ0t7ZhnIEr4X6DCf7pbc7CSw9hSov42Rw=;
        b=kHnV6S8usQp4rRBak0YQ1ieYE8C1ocZ/Y8vPyZKy0MdbK37wUll7GQINROymxNtzcL
         SsQCXNCUmAhGzFjZ66ry4ZCg132UQ3tDJjQUaT+GjLOKQhHsOYRSGt8oYISvv1Wsg4Rs
         l8AYez4q0phzLhgKA06ROD1JtTWelCAQWvvhp3b7Sh+1vE334aZpb01aOCu+BkRfhn4E
         LJJoukUjEr2RYtm15p7qolCL1nC3OdOc9Wa2yZLQY67+SMA/gWXHnVRbBGAIxUNO8UFG
         c1NvnafKsRF1VZ3I9cIaDT2x9+5yQTnB5yibRzu3+IprG/UCXM74Ph+8m1dQIkkpPf6J
         jPHg==
X-Forwarded-Encrypted: i=1; AL+hErGE4/qroRl9KW2XuWUfdqvAWUBpqq/6sBrv3K2KYd+J7uwuDy3S7m9pwzSbzQhXdtyVdi+XwsZKQGEOpisbsdi4sw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/O677foEGit7/MMGc2tAWJQWXU4ok5oadQ6MYK7PXjpaxRA92d
	nMro/4UMd8BjHy5YypNe7hZYMZLN39q97XcyaTmIg0sXT1DPdaFZxEqbwzJ+9vWaD4w=
X-Gm-Gg: AZFdTZdytRvWCQM5mUu2pcXkItyzNzVZeeoaIj6uo69sDszwGhuZDjM4OT2vybq4vXG
	S4I8LFSS/ppc3Ul+71zPV4UmIxhk2rLwD580ZcwLzdSzpl+gYASVxHLi4Cp0EvT2sNx7pDYroUh
	/W+LhbpsyApDQ/xKpCNXMPoh9LftFMB0r9snfe7V2vQ6Nx/CHdxKY2wUc983hMCZxUFW71hq5oe
	zNJSfbFpaNGjLsG2Xbvs0x7A8tRYoddQrF9zwx1bDQPQ3dumKrLRR7h1ncA5dw+ArOXukyszX+c
	ub5XVWxXB08ytomrml5Voa/jCQC9SCOPAYS+sR5xklebT+VgwpueLGJS9JNM3nWlKTG4/RvYa6t
	wNyNC+gXUO8Dln8uV4gi8jXHqrvKy7OVp1xern6bks4ORVLjjYsM4aR3s4e28yhi5CWuawf+rop
	cDHp1kj44ZJNYgb4geOiUhpeFWw6ZfJLY1P9PB8fJMsRyiQNToBo3erFKGwL4WV8Ao+wRNDlXY4
	LWalBdWUPXw7b1Vu9nr8/qHJ8Zl9PD6/xhv/sgrXfU4qrEWVAzfKIdVWQ5LChjOPjNx+btTeaU1
	QZYWiHq3EsLGRF1xA5cRh2rDHyMsUBEOOHUK1E4bBsZ3Dm9uZAbUWaJhuyT2xLlDn8aLbjBN+8B
	tLuniR7SkAN6cwVq6u+dRishm3+qxZ6w3u3ac0VbEZrR+M+WQBERFcKE2vDm/mhLXRNhabmQrSw
	lwVVrlxtfQ/5zeCc+WjRsll944cNWq
X-Received: by 2002:a05:600c:4712:b0:4bb:e561:ddb6 with SMTP id 5b1f17b1804b1-4bbeb8bcf78mr138852535e9.6.1796524943660;
        Sat, 05 Dec 2026 18:42:23 -0800 (PST)
Received: from [127.0.1.1] (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1703f80sm72773515e9.1.2026.12.05.18.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:42:22 -0800 (PST)
From: Alexey Klimov <alexey.klimov@linaro.org>
Subject: [PATCH RFC 0/2] clk: introduce CLK_GET_RATE_RECALC_ANCESTORS flag
 for firmware-controlled clocks
Date: Sun, 06 Dec 2026 02:42:10 +0000
Message-Id: <20261206-e850_acpm_clks_unstale-v1-0-3eda94959b0b@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMT3VQLU4P4xOSC3PjknOzi+NK84pLEnFTdRAtT4yTzVONEc8skJaD
 mgqLUtMwKsMHRSkFuzkqxtbUANDbML20AAAA=
X-Change-ID: 20261204-e850_acpm_clks_unstale-a853b7e3a79b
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

On Exynos850 the ACPM clocks are registered as children of the CMU clocks,
because the ACPM firmware has no rate read call, and ->recalc_rate() is
currently implemented to return the parent rate.
The rate of the parent chain is changed behind the clock framework's back:
the ACPM firmware reprograms the PLL on a set_rate request,
Initially the problem was described here:
https://lore.kernel.org/linux-samsung-soc/DLAZXSNZK6QC.1VFAX37XCXBOV@linaro.org/
Then was discussed again after submitting acpm enablement patches for
exynos850.

This is an attempt to solve it by adding CLK_GET_RATE_RECALC_ANCESTORS
flag that forces rate updates up the tree.

CLK_GET_RATE_NOCACHE only recalculates the clock itself from the cached
rate of its parent, so clk_get_rate() on the ACPM clocks keeps returning
the boot rate, and clk_set_rate() can drop a request because of the stale
cached rate.

Downstream kernel implements the get_rate() meachanism by reading hw
registers of CMU block directly and then matching the values to the entry
in some table that contains PLL rate for such set of values. The current
thinking process is that caching the last rate requested from the firmware
in the driver is not an option, since the ACPM may not set the requested
rate and, it is also expected that for DVFS clocks the thermal hw block
can change the rate without a request to firmware (the latter needs a
bit of testing to confirm though).

First commit adds a CLK_GET_RATE_RECALC_ANCESTORS flag. For a clock with
that flag, the framework re-reads the rates of all its ancestors from the
root down when the rate is read or set. The subtree of the topmost ancestor
whose rate changed is recalculated, so that siblings stay consistent.
Existing CLK_GET_RATE_NOCACHE users are not meant to be affected.

Second commit uses the flag for the Exynos850 ACPM clocks.

Explicit clk_recalc_ancestors() call was considered instead of a flag but
seems there are no good places to call it. The TMU changes are asynchronous
and the consumers like cpufreq or devfreq are generic.

Signed-off-by: Alexey Klimov <alexey.klimov@linaro.org>
---
Alexey Klimov (2):
      clk: add CLK_GET_RATE_RECALC_ANCESTORS flag
      clk: samsung: acpm: recalculate parent chain rates on Exynos850

 drivers/clk/clk.c              |  82 ++++++++++++++--
 drivers/clk/clk_test.c         | 217 +++++++++++++++++++++++++++++++++++++++++
 drivers/clk/samsung/clk-acpm.c |   8 +-
 include/linux/clk-provider.h   |   5 +
 4 files changed, 304 insertions(+), 8 deletions(-)
---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261204-e850_acpm_clks_unstale-a853b7e3a79b

Best regards,
-- 
Alexey Klimov <alexey.klimov@linaro.org>

