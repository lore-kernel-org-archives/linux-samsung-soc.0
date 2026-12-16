Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439357;
	b=IbFKcx7i1JEiREd6F6yEhdqLNVBSxK7CTucvqJNytHaSW63S65tpHWuEIFOY6bV3TijJ
	 PzbEIA4q/hlVU0nTWUImoftsZtC9dwMPnAoT2aqqxpeEt5v3repcNPEwWunqVanaCJpN1
	 oLWiN0eAxgWHGSbQm89TpySWE/Gj/FocAxmz0c/lCd0rurmUcOdSYsHFFvO9I5XeWp9Da
	 5haAMXC+Sqlj0H9/m7ZKr4kX2SwxTDINqM2oHtFwN7Sdsj0iVsU6I17ZuGZYlyBrUuUkd
	 ARgkQqieu0Q9MfqA4a1+gnca0rgfxIdDPo+UkM9CKJsmXCNaKwcmKbpfytwd6u5/9cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439357;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id;
	bh=xifqP7wtB8aXpmO+7Pi8eMe+2ECPBzHBkGsJoa070Rg=;
	b=jkyEA4+PZ/NduWX58WN49blXuq8smwaE7xSB7WGzU0Fyon8AkyImCfRtHl+i4zx6etL1
	 egLnBljfYqcwGL1vJy91erDK9T5SpBo8i06/pkcJ5URVsPWN7Ti85WIeCxPh61iLI/iYi
	 +8IbJbvIN/WjOxbFSZXhGMIhipF/3r5gEpcynCnwLFfMAnkiu7d8U93deU0pxfJ88u92L
	 wi/tavUhPB/uYwICsT6HtpGWDzHIwWQJPRRVraMzMkyXAhWJICEbqIX6vW16DKM67mAGa
	 ZJ8LJGtlodXUjEe8mO3LnIFZA8xKaz9RrkR5K2QqlePyZX3Duh9X4RB++7T25+cGFCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=timmermann.space;
	spf=pass smtp.mailfrom=timmermann.space;
	dkim=pass header.d=timmermann.space header.i=@timmermann.space header.a=rsa-sha256 header.s=MBO0001 header.b=RC+xRARt;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B0F606A31D;
	Wed, 16 Dec 2026 16:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=timmermann.space
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=timmermann.space
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=timmermann.space header.i=@timmermann.space header.a=rsa-sha256 header.s=MBO0001 header.b=RC+xRARt
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jqKTN0Tb0zMlvp;
	Wed, 16 Dec 2026 17:42:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timmermann.space;
	s=MBO0001; t=1797439352;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xifqP7wtB8aXpmO+7Pi8eMe+2ECPBzHBkGsJoa070Rg=;
	b=RC+xRARtfkFSpvkzb3tR93W8H4QojKS9DqASqiwZBQq0ubkAM5OIQWE867i7STRn6KE0H1
	tGWLi3GEF9//T5OZjS5aWqa27YKKtAqYCihsDGg4iVgytR1BRHx5X9cB8vc5g9aoo5m3YE
	ABx/M1PonGzlDL7BQMyc8FNPKSm73BkdWmJwAnOh2ZsNwKY8rFXNNkU0qo4pIa6ePsDLGn
	RACcSpVvyajYpo3f+CVyFaBDl/fFAzErc8pytQEjXj6FNTABwqUnE2Ihnnh6yQ+8DuJZYc
	hVcbvtPkAkGJOEIsJO8fMK0KzS7urSjTBYTP87rEr8JOb5uTOUYbnXyiUzTSjA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of linux@timmermann.space designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=linux@timmermann.space
Date: Wed, 16 Dec 2026 17:42:29 +0100
From: Lukas Timmermann <linux@timmermann.space>
To: Henrik Grimler <henrik@grimler.se>, 
	Lukas Timmermann <foss@timmermann.space>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
	Sylwester Nawrocki <s.nawrocki@samsung.com>, Chanwoo Choi <cw00.choi@samsung.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] clk: samsung: exynos5250: Ignore trustzone clocks
Message-ID: <ayK8d8uD1HtIuc6z@archstation>
References: <20261128-exynos5250-clk-tzpc-fix-v1-1-fb0d9ba7b2fa@timmermann.space>
 <20261207070112.GA19324@localhost>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207070112.GA19324@localhost>
X-Rspamd-Queue-Id: 4jqKTN0Tb0zMlvp

On Mon, Dec 07, 2026 at 08:01:12AM +0100, Henrik Grimler wrote:
> Could you please add information about the crash to the commit
> message? Did the error(s) happen occasionally on suspend, or every
> time?

Will do it on the next iteration. Quite obvious in hindsight, that
these infos are missing from my commit message. Just for information: 
The crash happened every time. The device seemingly goes to sleep
but errors out late in the sleep process. UART would be disabled by
then.

> Have you investigated whether all 10 clocks are necessary to fix your
> errors?

I didn't yet. It would be interesting to find out. But on the other hand,
I would argue that halting any TrustZone clock is an issue in of itself
as my guess would be that TZ doesn't expect to get it's clocks partially
turned off in any case. This only happens because no driver is bound to
these clocks. So it seems like a side effect more than anything else to
me.
