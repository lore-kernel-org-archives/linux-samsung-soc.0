Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850206;
	b=hvgmwroU7g9IQApkC0rc+c3Fz3tpFe3dC6b2iWoCeM0O28X3mLzUbWAaAI0dpdLiJC73
	 5uv8WyV2OzEBB9wTF/Tlh/IM0AkWL6+QtcaPkqXNKBOHWzNfTP0uiFsReo62J4AtJLkGP
	 nsQpwuGI2m9dBMfszhONPHm0DVP4oLIwaTjrr6UYUjQukKvhy9+uNGbrux3fZMN5TmpoC
	 hxTYFa8IxC0I/UfUk5izjYzRAPlTprqDIeib/7772/ZWKYd9phy9fiuEL/aCoe3f8xv50
	 J8uVzxEUOUV/Ls7P06X6lN2X6I7I1r2WPNR7fcAuvtWud9apHHH9H9lOH1MS4VSPMQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850206;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:X-Mailer:Thread-Index:
	 Content-Language:X-CMS-MailID:X-Msg-Generator:Content-Type:CMS-TYPE:
	 X-CPGSPASS:X-Hop-Count:X-CMS-RootMailID:References;
	bh=GJb2Qw9Y4w7WkdcqQheLuTMkqQR+eJOLY1+bNTHEaPI=;
	b=nXW04WOJ1TS0+nyt2kOtwyJudCLm1qr4GZxjODbbkyz2H6Da+PzfVl5VJvwzg56DPTY9
	 sotF123MbxCMcmLo6Ne+GxsH0TPY7l38HolK4lWcTasCGYfdrzBDKDN9TAR91ghJ4Ck5N
	 bAs5xehTkP3fxSJwFJqCFE3m/Etww6gJInnQgUExlBt1n+yaRlx/UJwlnVGE9oEzSPEju
	 l3exUZNGsl0k9xldRpB6MAi7rgW5O5OJQy/TqvErRHHvjL2+xyh7ZhnNj8n/M1XvqUDG/
	 n0WCitYRZEDgYHxD1mcripzB81uwAxbWW4WhvwSiwCZHWgWPvIMdY/j/8MIshrnPG8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=nwNTjZAU;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40EDC606A332
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 10:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40EDC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=nwNTjZAU
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261221105003epoutp0483db5cd4fb5c2e11944f5608dc243802~zPzwIuO752971229712epoutp04C
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 10:50:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261221105003epoutp0483db5cd4fb5c2e11944f5608dc243802~zPzwIuO752971229712epoutp04C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797850203;
	bh=GJb2Qw9Y4w7WkdcqQheLuTMkqQR+eJOLY1+bNTHEaPI=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=nwNTjZAUadXW4/jZwo6wd3Qrnh6cFFVERZPax10R3oFYOXpwSXPHwyIWgK8/oTTQs
	 BI/irxt+xNC3w0gJ0KkSngNkEv1wx68acOlq7HHvkTvjPFB7jbtN+XmRHz2pgyQdYm
	 koBt0Chuko0yY5Y8EVUzy9fBelMIsXKgJwLtvp9Q=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261221105003epcas5p28d5607fce205675ea81c51a791024c14~zPzv5EGAm1017910179epcas5p26;
	Mon, 21 Dec 2026 10:50:03 +0000 (GMT)
Received: from epcpadp1new (unknown [182.195.40.141]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jtFQM0Bk5z6B9m4; Mon, 21 Dec
	2026 10:50:03 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261221091711epcas5p46f89557bc10818d273e65dbf33106bcb~zOirLJKcg0438704387epcas5p48;
	Mon, 21 Dec 2026 09:17:11 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip1.samsung.com
	(KnoxPortal) with ESMTPA id
	20261221091709epsmtip165037ab2d28914e92810b324f9176202~zOio3-zP71348113481epsmtip1M;
	Mon, 21 Dec 2026 09:17:09 +0000 (GMT)
From: "Alim Akhtar" <alim.akhtar@samsung.com>
To: "'Krzysztof Kozlowski'" <krzysztof.kozlowski@oss.qualcomm.com>,
	"'Krzysztof Kozlowski'" <krzk@kernel.org>, "'Sylwester Nawrocki'"
	<s.nawrocki@samsung.com>, "'Chanwoo Choi'" <cw00.choi@samsung.com>, "'Peter
 Griffin'" <peter.griffin@linaro.org>, "'Stephen Boyd'" <sboyd@kernel.org>,
	"'Brian Masney'" <bmasney+clk@redhat.com>, "'Jerome Brunet'"
	<jbrunet+clk@baylibre.com>, "'Rob Herring'" <robh@kernel.org>, "'Conor
 Dooley'" <conor+dt@kernel.org>, "'Sam Protsenko'" <joe.skb7@gmail.com>
Cc: <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>
In-Reply-To: <20261221-clk-samsung-nr-clks-v1-4-daab0fa130a0@oss.qualcomm.com>
Subject: RE: [PATCH 4/4] dt-bindings: clock: exynos850: Remove unused
 DPU_NR_CLK
Date: Mon, 21 Dec 2026 14:47:07 +0530
Message-ID: <360062456.61797850203021.JavaMail.EPCPADP1NEW$@epcpadp1new>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQJYFwzEFvSEndjA32sya5v1NUQbbAIY98uhAm43NNS2TfBK0A==
Content-Language: en-us
X-CMS-MailID: 20261221091711epcas5p46f89557bc10818d273e65dbf33106bcb
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261221083610epcas5p47b8691bb006f5bacbbb96f417d117eb5
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
	<CGME20261221083610epcas5p47b8691bb006f5bacbbb96f417d117eb5@epcas5p4.samsung.com>
	<20261221-clk-samsung-nr-clks-v1-4-daab0fa130a0@oss.qualcomm.com>



> -----Original Message-----
> From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Sent: Monday, December 21, 2026 2:06 PM
> To: Krzysztof Kozlowski <krzk@kernel.org>; Sylwester Nawrocki
> <s.nawrocki@samsung.com>; Chanwoo Choi <cw00.choi@samsung.com>;
> Peter Griffin <peter.griffin@linaro.org>; Alim Akhtar
> <alim.akhtar@samsung.com>; Stephen Boyd <sboyd@kernel.org>; Brian
> Masney <bmasney+clk@redhat.com>; Jerome Brunet
> <jbrunet+clk@baylibre.com>; Rob Herring <robh@kernel.org>; Conor
> Dooley <conor+dt@kernel.org>; Sam Protsenko <joe.skb7@gmail.com>
> Cc: linux-samsung-soc@vger.kernel.org; linux-clk@vger.kernel.org; linux-
> arm-kernel@lists.infradead.org; devicetree@vger.kernel.org; Krzysztof
> Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Subject: [PATCH 4/4] dt-bindings: clock: exynos850: Remove unused
> DPU_NR_CLK
> 
> Number of clocks of Exynos850 clock controller was moved from the bindings
> to driver code in commit 56d62cd46dee ("clk: samsung:
> exynos850: do not define number of clocks in bindings"), but one define
> DPU_NR_CLK was left alone.  It is not used anywhere and not needed at all.
> 
> Signed-off-by: Krzysztof Kozlowski
> <krzysztof.kozlowski@oss.qualcomm.com>
> ---

Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>



