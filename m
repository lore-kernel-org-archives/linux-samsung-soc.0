Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850206;
	b=b+lFpnB05NWLPaRyMjH4OWp7fFkYyJ5vN0F82MVxg+wh7mLl9DPsPyUGYeC3GnoNIRnj
	 /6YAgEVIF6tlvlj8OsLVzI9/t+B7MZovePis6mHpmBb5I3fS8Zwu+43Jt2nHvSdR25Nhu
	 Xb97GZqvcOtgmeLh0plWeBUeVS9Aa6sRkfVWgqdeAzKYF7FgMsGGOncdwcy7rngJ8kPKZ
	 mPqC5V3+pzefTYuqOZ1yN71wMxSf67NWUIfYDBYffJla0likmyfu4CgzruhtqfeAs7EW6
	 ksHKTP2j/AP13bN8sYDRjQdlY92ufyMEwqBxMXGrtLNunc9+3EmCHSvSXr/WxZSosdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850206;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:X-Mailer:Thread-Index:
	 Content-Language:X-CMS-MailID:X-Msg-Generator:Content-Type:CMS-TYPE:
	 X-CPGSPASS:X-Hop-Count:X-CMS-RootMailID:References;
	bh=CCbGheXDlR7KgxVKhrmVYlnXS+zCTTYwEiK/lzJ5diM=;
	b=2l4G2W0uFUz8HFRnKrjwNmYPbma3i3EpppYM2LFwXSZZSuvIZeVNgGb8xWns5+Iv32Gb
	 Z1NReMcxFCGwAIrkIgaR/pl9CEZXGLjXSdzuGo7lvQyg/6N8dEmAFd8YRR6fhPrnhbi2G
	 2BZXrBDZltjc2pkew4A5FhyM0AIzLpSQR6gyAeQ0Xueud+ifkb7Sb9NKyuzr5uea7gnmX
	 196OzvvyLiJvZIyZVraGkEpy++1BE5zJyfARTllXb2BuKy7a7jKco9tQi3ihIZB1//vVJ
	 kNdPO1IcD4Zmc25VM9dANfrVsoMFq7hpx+pgnvgIfSlysMS/Z/hWHcKgWiyxrxxdESw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=UZP1yIhw;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46889606A339
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 10:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46889606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=UZP1yIhw
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261221105003epoutp011adf445197d607c332e586762d1cb8d9~zPzv7VmbV1585615856epoutp01C
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 10:50:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261221105003epoutp011adf445197d607c332e586762d1cb8d9~zPzv7VmbV1585615856epoutp01C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797850203;
	bh=CCbGheXDlR7KgxVKhrmVYlnXS+zCTTYwEiK/lzJ5diM=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=UZP1yIhwj2Miw7VKK3EGcwgaRICTrfhvZXxBOyTVqIQuHpmS7Ci0vRqbXLoPUESO0
	 wEaIp++cgQzKsJsB+9JKZlTnnqz5yFV7yd6wXUJpVsKOHi69KyddxK8pxC5IWVXg+D
	 0YugxWw+uIfaL69wN1syjIWWt0LrAaPUNX31nzxY=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261221105002epcas5p199e78adfe5a801f27fadf757968ec0cf~zPzvjGKOJ0833608336epcas5p1J;
	Mon, 21 Dec 2026 10:50:02 +0000 (GMT)
Received: from epcpadp1new (unknown [182.195.40.141]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jtFQL4hxhz6B9mB; Mon, 21 Dec
	2026 10:50:02 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261221090848epcas5p33646ed002518e0ffb6327d481de6ffef~zObWajoHO1674516745epcas5p3l;
	Mon, 21 Dec 2026 09:08:48 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip1.samsung.com
	(KnoxPortal) with ESMTPA id
	20261221090846epsmtip14e9662b16b9cfcd52f3e982053b5ede7~zObUVoGOv0890008900epsmtip1e;
	Mon, 21 Dec 2026 09:08:46 +0000 (GMT)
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
In-Reply-To: <20261221-clk-samsung-nr-clks-v1-2-daab0fa130a0@oss.qualcomm.com>
Subject: RE: [PATCH 2/4] clk: samsung: exynos7870: Do not define number of
 clocks in bindings
Date: Mon, 21 Dec 2026 14:38:44 +0530
Message-ID: <1653986196.21797850202646.JavaMail.EPCPADP1NEW$@epcpadp1new>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQJYFwzEFvSEndjA32sya5v1NUQbbAEf7uTsAU4uq+i2XrZnoA==
Content-Language: en-us
X-CMS-MailID: 20261221090848epcas5p33646ed002518e0ffb6327d481de6ffef
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261221083603epcas5p45923b762f807b736e757c70dd905d7c1
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
	<CGME20261221083603epcas5p45923b762f807b736e757c70dd905d7c1@epcas5p4.samsung.com>
	<20261221-clk-samsung-nr-clks-v1-2-daab0fa130a0@oss.qualcomm.com>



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
> Subject: [PATCH 2/4] clk: samsung: exynos7870: Do not define number of
> clocks in bindings
>=20
> Number of clocks supported by Linux drivers might vary - sometimes we add
> new clocks, not exposed previously.  Therefore these numbers of clocks
> should not be in the bindings, as that prevents changing them.
>=20
> Define number of clocks per each clock controller inside the driver direc=
tly.
>=20
> Signed-off-by: Krzysztof Kozlowski
> <krzysztof.kozlowski@oss.qualcomm.com>
> ---
Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>



