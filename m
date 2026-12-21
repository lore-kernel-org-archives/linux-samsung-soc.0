Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850206;
	b=eF2KtTKcTPKL7+F6b0mea54pGmwyvluOmuGlyEP87iQJ5GA3gWheu94JmnTNB0HABhec
	 uQNe423TyMVRjqbCoaBz2JTVNsva1Dv/HRyNZnaU6X0NzXi7w9kz63SOao1ZsgjgND36i
	 ehqwMY/SzdRxfsGGjyjC3MX6zYSqPg9BAuwp+yT/D1vR/s/MpiKzpgEruq0Jnl4Jmq42E
	 F63IR84FEK5mNzjESUYbod0/LzO+AhKxtKx3HoML8/Ol04wwx3LoMaixz8k7QaFBl0rlG
	 ByCRCgLmuVnbc9y/i2GW3nWK8jYvttJf3epj+Rirzq9ZIBgv/q4u4iwO9z/XXNfjptw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850206;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:In-Reply-To:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:X-Mailer:Thread-Index:
	 Content-Language:X-CMS-MailID:X-Msg-Generator:Content-Type:CMS-TYPE:
	 X-CPGSPASS:X-Hop-Count:X-CMS-RootMailID:References;
	bh=eDeWovmsIyIS70Hae2pL6edqqe87JG9Eh9YhFEWoSfc=;
	b=f8IZyN7tDZgtb2WK9pB9E+s+VfjwMAUyBX82t93Gd+SFQvSNHatoNbvblsVX1HU4gg+n
	 dxV4PNfJqIDJhkHdsMciUe1k8NGhy9imIwaYZEkravPWRPLdn21ojZe959aOfVGEv5K+o
	 4nOH2VIu7pQxBk8a1L6TVFYbG5Y390zNKFvNYXhNkut810bMev/13zfcGt67HLwmQzy52
	 QGgQUu/neOtKGXtfwIYmU6el3O9IYBB/ZZwEfJOJ4ALBI0ZFifYWDz7vYyPtGQvZQPwMF
	 9hPGmt3PQe1gjvss/WNkgNcnUWfAUbqiAUUTBVbIqDYj34KDSYFT0NX55VI9K4mJFtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=P2UpktlF;
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43229606A338
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 10:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43229606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=P2UpktlF
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261221105003epoutp02a846f29b34a26ec9cd3a5a69d7ae0281~zPzv1UOcG2134721347epoutp02k
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 10:50:02 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261221105003epoutp02a846f29b34a26ec9cd3a5a69d7ae0281~zPzv1UOcG2134721347epoutp02k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797850203;
	bh=eDeWovmsIyIS70Hae2pL6edqqe87JG9Eh9YhFEWoSfc=;
	h=From:To:Cc:In-Reply-To:Subject:Date:References:From;
	b=P2UpktlFC1cxWhy0/8+v+hh7N2GiAGgBYPykkj+ksltgAfn3/B2FB5oTNHwTtPWDc
	 sAUorSibIbil892DLf9o1QUreKH7Sj7wblTohBbw9N8JfnMypdCn4CnxsDSqdXiuut
	 s30MrrN3jstBnez8yWOafTmwQg9No5mhFppupVoQ=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261221105002epcas5p3a3bf0db47c961ba4a119270ec4b65668~zPzvWq11f1540015400epcas5p3B;
	Mon, 21 Dec 2026 10:50:02 +0000 (GMT)
Received: from epcpadp1new (unknown [182.195.40.141]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jtFQL3B76z6B9m8; Mon, 21 Dec
	2026 10:50:02 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261221090410epcas5p4a614ebbea8bccc9bb9784512a8b1831a~zOXTKqIAw0418904189epcas5p4E;
	Mon, 21 Dec 2026 09:04:10 +0000 (GMT)
Received: from INBRO002756 (unknown [107.122.3.168]) by epsmtip1.samsung.com
	(KnoxPortal) with ESMTPA id
	20261221090407epsmtip18c651bd00489c1fb894c11b65ce22b06~zOXRF2EQ00913809138epsmtip1z;
	Mon, 21 Dec 2026 09:04:07 +0000 (GMT)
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
In-Reply-To: <20261221-clk-samsung-nr-clks-v1-1-daab0fa130a0@oss.qualcomm.com>
Subject: RE: [PATCH 1/4] clk: samsung: exynos7: Do not define number of
 clocks in bindings
Date: Mon, 21 Dec 2026 14:34:06 +0530
Message-ID: <1860250540.01797850202428.JavaMail.EPCPADP1NEW$@epcpadp1new>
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
Thread-Index: AQJYFwzEFvSEndjA32sya5v1NUQbbAFXAQJRAXYhXD62W7zsYA==
Content-Language: en-us
X-CMS-MailID: 20261221090410epcas5p4a614ebbea8bccc9bb9784512a8b1831a
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
X-CPGSPASS: Y
X-Hop-Count: 3
X-CMS-RootMailID: 20261221083602epcas5p3251b4c86ec21fdaa02c6800eb3344703
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
	<CGME20261221083602epcas5p3251b4c86ec21fdaa02c6800eb3344703@epcas5p3.samsung.com>
	<20261221-clk-samsung-nr-clks-v1-1-daab0fa130a0@oss.qualcomm.com>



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
> Subject: [PATCH 1/4] clk: samsung: exynos7: Do not define number of clock=
s
> in bindings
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
Thanks!
Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>




