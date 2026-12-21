Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843546;
	b=PDxtHw+SExH6EECr04wVLtbBVrmySrKUAG23alM3MX2QkW/i8k1YzeGykRKzJ/Fq/Qk1
	 uWdaOZ3iXG4norBw60QmtqjNQpzZY8pMz3lRoA5QeJ9Y1IJmjv4gBrgnotQ/xLtVQZhfa
	 n1OuVu+s/1SUjWBdcbqZ9itrmVZp/Z1gI7B5NXdCmshnCeEyKq7PycVc1QU1bJn1idNNi
	 DhmX+s/CqunIScO4cSri7nAJTlGfDYnzoaSCFNDfoiGIo+tnGfn/fhLy+ewATB1J18s+h
	 WNKyA/M/9/+cwT/OZzOnvhBzrpTEw3C4s7F2MRMkCTvZnkWfT/8y8MIdmQuMHdClHcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843546;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:X-Mailer:Thread-Index:
	 Content-Language:X-CMS-MailID:X-Msg-Generator:Content-Type:CMS-TYPE:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=aU0WueuD2H//Mom7lnx7a4YW4sJ+Ce+gYosnYvYHAPQ=;
	b=aHHRXMhffU14AYcX8lvJ/mZuAIwMZLTNP5GQW4e5xagYjFbro6ItCnZ8IWfKZWvbxkZM
	 hVdOCiL3ymbtKKVQ112WtYaby//UM57xfDczB9qDqR3OkK5xZLSdwT7fPemqlUomMK/Jj
	 0KWkmGk0yccK6T6aS95RIs1Y0AT7fHTWBZ3PwCqtUA2T7YkYqZKGRwrHr4VASmbbmsQFT
	 W4DSFR8GNnXef5r4koXleQ90/DOS3VIEPeAph4OIqVkZTlFspAnDkJ4XPJwcg8H+Y9n6U
	 MoM+eOpXibOcyazRLFZG5EDyHGazIfKyDnjFBiWjvIfcQsYtgyva9GzNIDdrSkMF/1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=dElkXeor;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C22606A33F
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 08:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C22606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=dElkXeor
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261221085901epoutp0164ed5f7974c0e4c1b698042031077b2e~zOSz5kBpR0401404014epoutp01T
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 08:59:01 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261221085901epoutp0164ed5f7974c0e4c1b698042031077b2e~zOSz5kBpR0401404014epoutp01T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797843541;
	bh=aU0WueuD2H//Mom7lnx7a4YW4sJ+Ce+gYosnYvYHAPQ=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=dElkXeor1oZLSYOuqtQYMG9K+7la1iFiCzE3waeIXYBoflPC8NKh6aImJj71EeSk+
	 U185jrc7TQy+vBP4aZp7W3JCRx3qk3DnT//z1lJtPBJfpOl37z8y1PGXRt68t6M300
	 3wK6ZXJkuEPQoZHGVj+zNxqZKBLRuGT3YPyezzHw=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261221085901epcas5p3740d216c3f17cd65bc581be0f89cf851~zOSzYLtoH0275202752epcas5p3y;
	Mon, 21 Dec 2026 08:59:01 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.89]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jtByD279gz6B9m9; Mon, 21 Dec
	2026 08:59:00 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261221085859epcas5p1bc23d00eeba139b0eb386bd4015163d5~zOSyDgQuO2366423664epcas5p18;
	Mon, 21 Dec 2026 08:58:59 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261221085857epsmtip2360e0a66d1d220da56dea6bde6309b5c~zOSvwTAjD3036330363epsmtip2X;
	Mon, 21 Dec 2026 08:58:57 +0000 (GMT)
From: "Alim Akhtar" <alim.akhtar@samsung.com>
To: "'Krzysztof Kozlowski'" <krzk@kernel.org>, "'Raghav Sharma'"
	<raghav.s@samsung.com>, <s.nawrocki@samsung.com>, <cw00.choi@samsung.com>,
	<peter.griffin@linaro.org>, <sboyd@kernel.org>, <bmasney+clk@redhat.com>,
	<jbrunet+clk@baylibre.com>, <robh@kernel.org>, <conor+dt@kernel.org>
Cc: <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <is.gandhi@samsung.com>,
	<ts.amit@samsung.com>, <pokala.reddy@samsung.com>
In-Reply-To: <5f9ecc81-a8e3-4665-b342-3b7e41a163cc@kernel.org>
Subject: RE: [PATCH v5 00/14] Add clock support for Exynos8855 SoC
Date: Mon, 21 Dec 2026 14:28:55 +0530
Message-ID: <001301dd9129$846d38a0$8d47a9e0$@samsung.com>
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
Thread-Index: AQKE52TNYXyw8X5JwYsW7/R6fUbq5gL+b42gAj8EkG4CqFYTrLXZUzSA
Content-Language: en-us
X-CMS-MailID: 20261221085859epcas5p1bc23d00eeba139b0eb386bd4015163d5
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc
References: <CGME20261210063244epcas5p1a09d48a4b8e62999cf0ada41d80489fc@epcas5p1.samsung.com>
	<20261210065023.3056582-1-raghav.s@samsung.com>
	<000501dd9124$d8e688a0$8ab399e0$@samsung.com>
	<5f9ecc81-a8e3-4665-b342-3b7e41a163cc@kernel.org>



> -----Original Message-----
> From: Krzysztof Kozlowski <krzk=40kernel.org>
> Sent: Monday, December 21, 2026 2:12 PM
> To: Alim Akhtar <alim.akhtar=40samsung.com>; 'Raghav Sharma'
> <raghav.s=40samsung.com>; s.nawrocki=40samsung.com;
> cw00.choi=40samsung.com; peter.griffin=40linaro.org; sboyd=40kernel.org;
> bmasney+clk=40redhat.com; jbrunet+clk=40baylibre.com; robh=40kernel.org;
> conor+dt=40kernel.org
> Cc: linux-samsung-soc=40vger.kernel.org; linux-clk=40vger.kernel.org;
> devicetree=40vger.kernel.org; linux-arm-kernel=40lists.infradead.org; lin=
ux-
> kernel=40vger.kernel.org; is.gandhi=40samsung.com; ts.amit=40samsung.com;
> pokala.reddy=40samsung.com
> Subject: Re: =5BPATCH v5 00/14=5D Add clock support for Exynos8855 SoC
>=20
> On 21/12/2026 09:25, Alim Akhtar wrote:
> >> link to v4: https://lore.kernel.org/all/20261203151046.1562399-1-
> >> raghav.s=40samsung.com/
> >> Link to v3: https://lore.kernel.org/all/20261113110612.3265841-1-
> >> raghav.s=40samsung.com/
> >> Link to v2: https://lore.kernel.org/all/20261009120137.2801911-1-
> >> raghav.s=40samsung.com/
> >> Link to v1: https://lore.kernel.org/all/20260728121111.2077860-1-
> >> raghav.s=40samsung.com/
> >>
> > Can you please take a look at v5?
> >
> > Do let us know if you have further review comments on this series.
> I do little review just before and during the merge window, so probably n=
ot
> soon, but more important this has unanswered Sashiko comments of which
> at least few look reasonable. As I explained on DT IRC a few days ago - d=
on't
> be surprised if patches are unreviewed if Sashiko feedback is unaddressed=
.
>=20
Thanks for a quick reply. The v5 change list does mentioned that few of the=
 Sashiko comments where fixed,
those were the important ones.=20
I am not sure if expectation is to reply to all the Sashiko comments?=20
When Sashiko-bot replied, looks like it didn=E2=80=99t=20copy=20me,=20will=
=20check=20with=20Raghav=20offline.=20=0D=0A=0D=0A>=20Best=20regards,=0D=0A=
>=20Krzysztof=0D=0A=0D=0A
