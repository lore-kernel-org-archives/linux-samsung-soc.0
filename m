Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993312;
	b=xnKGSNKM8afHDcHNzVYUSqOWPwA5EJty97TulaBzdf7M3yu44+3L9Gd6mLyT27soYc2V
	 /ko8taxk+XWXrtXJtmRuGMCceOFHYfpIrNxsyYwqtDOUnXKnfyaFhexWf9rjL2NuhoSWh
	 CwNCFEnyTAyzSx24Mn2PnXay6XkRaxz6Q1excPKSWmJkCtuEs20YK1KHZIySbvohJti+s
	 jpw1oFX/JzumYwdWLQCiD+EAw/YLuUyXJFOrDLpjTrhugtdKVrbajRklHCj/sth916DYs
	 swnGUEEXhZqkn2MWnPX9RmRGsuBGVUDaDSsVn2me4RYzX2NaqI0Kr5uIvlt7hu0FB4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993312;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:X-Mailer:Content-Language:
	 Thread-Index:X-CMS-MailID:X-Msg-Generator:Content-Type:CMS-TYPE:
	 X-CPGSPASS:X-Hop-Count:X-CMS-RootMailID:References;
	bh=2ELezhhGoryNSJS4ayduB1uj4Rjy7a3I+vtrDBtlo08=;
	b=tzfA5GpN4sLfEV+/WMswC+kR51TJEOuSnS66+X986fk/ireKNkNFcNkLLUgddJEC0Ylu
	 /Z0idoCadx/Ey7qOSMT3wkzaCQC4BCtzuINQHvz9iIqhmSsd+H/edHApMHCSItJE5pfOq
	 jCPTkVLeLJL6uquJeuDNOaMWHkgLicQw2bblFN2jhzLfse6PtuJ49HXIi6Tq5UwQKfRqI
	 ZOWI+QT33HQM+dTwQrNDp8ccDVM07Sgs0aX0b7qRWWhRjGrUjM/bfyN+qiNJdM+S9Yu/3
	 1u65RENYKFbUvLQxK2pq2FzJx9HCCGre+Gk7j5IZjPL3smpeMNmjDsddTZjvGD0UkHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=GCe6plyN;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B954606A338
	for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 02:35:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B954606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=GCe6plyN
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261223023503epoutp019b69d4edb9f3dc3e9fa66377a5359c4e~zwWIJdeOf2856928569epoutp01Z
	for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 02:35:03 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261223023503epoutp019b69d4edb9f3dc3e9fa66377a5359c4e~zwWIJdeOf2856928569epoutp01Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797993303;
	bh=2ELezhhGoryNSJS4ayduB1uj4Rjy7a3I+vtrDBtlo08=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=GCe6plyNg0y85FG46wIRJ21Njzu3quHOAOrDk3Vq8W1GjlGbuqlt6GUDlOkX9unDk
	 sdtZeDU5c3GTeb/bXPqm62iR5ZWADxwaTKQblzU3LD4CgQVlQjF0rEnMrqGu8RhXfD
	 RWNkb/iRFxNlTuPQXVOhcXZqvKfqvaF2xXXDMHWs=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261223023502epcas5p1ba0ec57ef18881b87b74a3fa1a40bdb0~zwWHqSu5M1814918149epcas5p1F;
	Wed, 23 Dec 2026 02:35:02 +0000 (GMT)
Received: from epcpadp1new (unknown [182.195.40.141]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jvGLG3Ypyz6B9m5; Wed, 23 Dec
	2026 02:35:02 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261222162625epcas5p3e209d357fd277ceebdea43ac0495a91f~zoCu8aIO_1774617746epcas5p3s;
	Tue, 22 Dec 2026 16:26:25 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261222162623epsmtip2dea876ba11f728ef41cdbebabda3f5c7~zoCsjAOuq2761527615epsmtip2O;
	Tue, 22 Dec 2026 16:26:23 +0000 (GMT)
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
In-Reply-To: <20261222-clk-samsung-nr-clks-v2-3-331151a43e79@oss.qualcomm.com>
Subject: RE: [PATCH v2 3/5] dt-bindings: clock: samsung,exynos7-clk: Remove
 define with number of clocks
Date: Tue, 22 Dec 2026 21:56:21 +0530
Message-ID: <360067785.01797993302480.JavaMail.EPCPADP1NEW$@epcpadp1new>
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
Content-Language: en-us
Thread-Index: AQHnxMsk7f9b8rUkG9pH/MSnx70lNgDxD+dzApOSpke3OLNtwA==
X-CMS-MailID: 20261222162625epcas5p3e209d357fd277ceebdea43ac0495a91f
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261222151833epcas5p428e5fa80338b9923a9213297914eea75
References: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
	<CGME20261222151833epcas5p428e5fa80338b9923a9213297914eea75@epcas5p4.samsung.com>
	<20261222-clk-samsung-nr-clks-v2-3-331151a43e79@oss.qualcomm.com>



> -----Original Message-----
> From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Sent: Tuesday, December 22, 2026 8:48 PM
> To: Krzysztof Kozlowski <krzk@kernel.org>; Sylwester Nawrocki
> <s.nawrocki@samsung.com>; Chanwoo Choi <cw00.choi@samsung.com>;
> Peter Griffin <peter.griffin@linaro.org>; Alim Akhtar
> <alim.akhtar@samsung.com>; Stephen Boyd <sboyd@kernel.org>; Brian
> Masney <bmasney+clk@redhat.com>; Jerome Brunet
> <jbrunet+clk@baylibre.com>; Rob Herring <robh@kernel.org>; Conor Dooley
> <conor+dt@kernel.org>; Sam Protsenko <joe.skb7@gmail.com>
> Cc: linux-samsung-soc@vger.kernel.org; linux-clk@vger.kernel.org; linux-a=
rm-
> kernel@lists.infradead.org; devicetree@vger.kernel.org; Krzysztof Kozlows=
ki
> <krzysztof.kozlowski@oss.qualcomm.com>
> Subject: [PATCH v2 3/5] dt-bindings: clock: samsung,exynos7-clk: Remove
> define with number of clocks
>=20
> Number of clocks supported by Linux drivers might vary - sometimes we add
> new clocks, not exposed previously.  Therefore these numbers of clocks sh=
ould
> not be in the bindings, as that prevents changing them.
> Remove it entirely from the bindings, once Linux drivers stopped using th=
em.
>=20
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>


