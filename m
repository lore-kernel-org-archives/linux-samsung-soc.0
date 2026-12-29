Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558655;
	b=d2lRgY+jo48YVrMFsHRmbiGfzetwTF9ovwgtR3dxc7vVsGRWOskeHdi9OTqclG+gFCet
	 mCwrHUreQaEPwxfaCugiBZUVxkQDg7ymtORSdbgrN63QBppNfyA0QeNPQw4Tm1hzL5i+u
	 4/GvB5TWLYgMeEf5SSSL8Q+vf+YBscJJ1pja1+/PHxvh40XYemwaOzC8GmboxN7LOfI9N
	 ExD6/Tj1ItMUu1/uMPIPBMdDx00O4AuqTrcjRjEFTKsOWsAFgJ4XUOoe3zD5bXHnGDPF3
	 Z1eAzmYwqpOml3MXSlXqmv5UI5ERyhGYhuF6RkMzVlAh9e0kXp1BsGufSSGUNJc+BFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558655;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
	b=fgpRdKRAQ7B4YaMOKxfz20iHTfUlWf7/dgYRRCq8GSqLDupfOEljl2f2ZLPK5Eye3zqo
	 n6zKTcr2x4oR90KAF88/M3IX92wFa4FYqYDvOetP280PjyHBag/lFn9RYcvidWASIi7BP
	 lHSdiRjH4g8ypQgOb4cXpkaGlHSy70Fcr/y45vT3CEmWffqIADpzD0RdvqiFn1VLe6io4
	 /9OvxNtzPT3HLrnzxlKXo+ahdpvpMZc8nGbeD3MUmI/gT5vQRnNZxD7gNDLJbU9r+OIYH
	 Ll8Bd7RcvrG1QAlwKNfZ1zisxX+9A4qMSwvfUc0mnBPFgV7UadJ7jYnJnR2pNYMtS3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="krQ+l/o2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTfR9Qub;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBF4606A686
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 15:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBF4606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=krQ+l/o2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTfR9Qub
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFVNJn2048495
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 15:37:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=; b=krQ+l/o232M5hwHF
	73PQmUeRnIBZzK5vG//vuZb9WQnJbfZFCEwJEDmLEZA892dXCFd+vtwP/byTenij
	6QtCM01WdLZNYs0uUFGJcHrJmIy6QkKhfmD0j5hobnHVpoggrd36QN6R7TFm/gol
	YOKySHr7puihUNtyXVgfy4f/FgvbyvEctQtk4LpzZkzKnU+n/rz34H73g/6DX44V
	EvZd2pBdlns7kZ3lyUrcevrNLHs/+57Ip+1qNXxF1uijXnt1KJtAmpis7aHICaY9
	tgoCOVkmtcX7qRNJF//u/5xdLvmkg8/KdszTKbDqi5yHp/M8KWBPlCaIW3o2xsbC
	9Dstxw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstu8fq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 15:37:34 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f69fa74768so64451345ad.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 29 Dec 2026 07:37:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558653; cv=none;
        d=google.com; s=arc-20260327;
        b=Ik+PBHctVGZlNKLQKch9MZDs1nQ2fdqgPhjxO3S6iZmlTpQ+uA3az6wJlpZTAlH0Jd
         09AiAHx3atNIPrb2XQFuUVP5kOhrJdyfricYNm8v6V58NV1m3HRqA5/TuJuTS/vAA7FL
         7GrasGW+b7SB0FXMgFvNWBZPiKPPUAk1lFwLHk6MFNprleMy5/KUbEY4IsqeorvAXdyr
         NMwGs+Vng1dqkTYTi/g5+JiGhayvu4Kz3T1yDRY98mRe9moC5R1etmIQOPZfEhyJsMHu
         BObjtDGUnt1YKGzjjAh64NTWubXZEExB7pSlBi0789zInFvz2hAuT/b2f+Qox17+/c55
         1Maw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        fh=4FC85v2asH1ENR8uTCA/Gh00FY6XemLnBWCxuZz2vU8=;
        b=f7twe46Gcphcls/v0okVe8QaaVO86eDtcs7K9peS5ILH+yjAB5rlJFT+DzLE1wJvDi
         K//ntUQncwjpTQF5ypRmzUQiukeWdPRkGKvF7d8tZzvTfCpHyxY0JsETjhFLa5ifK/D6
         5xwQG1NdK/s4ejbpstm+x4d0diR93OagMM45qpwRNSYrbz0y1MhKmqqgPxU+KAYtrOgQ
         QXVfLw7t8DwnzZK00adxIRN7DtnMJeUYZ0dl/3IUzahpSZJMZg6QE7l1oBBb2WsOqF7I
         iJDAQ+fF8N9AKcfjxtlFh/j6czBLKsoUKsSrDu9Y8/jpk2fkIQ2SEQ6jb4xBgtMEDj7a
         fsDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558653; x=1799163453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=gTfR9QubLLI18fN91LAJa1qaWM3MRe+sHCD8r/gagwfYhxKpouj9U2S/VuT5s3p2ak
         PpyQv0pRAHNqKiQ+4pytICbT5vE7GUB3RXpdvsdG4M093eilzXzlycuW91ENNvf6N8cT
         JdnRQTwgxaZaDwMIeA/c3CrUb7jGtQ2na4GK7HRdAiYo+HKYod49a7E0CbImm9G02A3N
         UT8/6pxcHaTch+AlSiwuk6TCWZsMSPPvhO/jREPaC8SrVupixHIAXvhACKcZHRmRnVgL
         s2EvHiJjElAYmP1X8rpNaSdzXHZolDGUsgIQRU9/acNK7XZ0uIHY/QuUhSeyePOArZVd
         DiQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558653; x=1799163453;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=l38oOKGCl8yhVfHN2za1bAkLW5104xnSlUH9N7BvXO7WN2ZjFl5MMNixejl2b/+OXY
         9UlqRcaiusEzGJvi0NER8Fag9sf/uHefaH7sXu72xLIGgjhapxRaQpMDGtoxWiK7JRE7
         26oqeWztoVYEpK0SHdA6buvcJK6XqdeZpehSh0YryJq5O3BW1K5mHRs0XO/aj1UeiEeO
         4ZMwYPS+LS01gFHzEshSsTFVfbS8Z9fuFJ6SVXdVp84hDj9LgYqIwvYbK6zw0MV6c6Gm
         LdgCrrvC/EgpP6i8y3tp+hn1+IlmRJ2Miex7f6LYFMZMypNKRPdMz3t/MIEqiJYtQlcI
         LmGw==
X-Forwarded-Encrypted: i=1; AL+hErHFE8DW/oTEq2SEz/1IFBAuC5QEUNOV7K+WXuYAu1qL6asJ9c2I7tEAuuXaNcSY9UCn4rYju79xksY3e7ACBjr1pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEgGL6YvU3p4z68Dtj2yUN7X+qiUW252YyVOvaq81UqNx9oaoDB
	AIcKsOOdYeIcKqTW68AFUFLiqCUJfo65a3+5qss3UpOWEawTq8U22NRtsa1mw7PYKV4ocNtFPHj
	1Gct+RGhwI+wX+2CPBDdjOlnuRI6ElyDaOO+RuhatlJss8IYGR4YmBK0hOANKMSR+kz5w5sk2ku
	ioYhofpyYVfimtGDZ38LPBjWqwEuQsanX8Pulu0iWxcVJyRa2n
X-Gm-Gg: AZFdTZfWYTU+fSXZIszV2735f/EuXUhKgPyZaSvSL7tT4jIHPB2Vux6dx9Agk6Dhk+q
	Qu2vdzYvwVDCMX2rpgH9gu4QxoZR/AeO9xAbVykNjCrZANvabgLSkqc67jOn5a6YN20fp6UhVDH
	rHLwWps2edCjCe9qfgi1tsmS8onIBOY9H2QTgdjdULhJhr1aCnAqJfZ+MxEzb81W3344th
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id d9443c01a7336-2f80c961b7emr63969525ad.38.1798558652987;
        Tue, 29 Dec 2026 07:37:32 -0800 (PST)
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id
 d9443c01a7336-2f80c961b7emr63969115ad.38.1798558652507; Tue, 29 Dec 2026
 07:37:32 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:37:20 +0100
X-Gm-Features: Aa3M54rUKg1KDZym8WouohKDGoU6Gbw2JJmiyQZ_-kwrG2DC5SCRDC2f0xtd4dw
Message-ID: <CAPx+jO-pULVyQ4ZBEq8pNJ0Qu6eNWma44Q8Js8a5icoi6cyUtg@mail.gmail.com>
Subject: Re: [PATCH v4 7/9] pmdomain: core: use dev_shared_sync_state instead
 of genpd_sync_state
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX/EYoGUsXUAwT
 8Hvp2N+mu2PJyARBQ2HMZ5CuRUQqWBjOL3kRkC5J/wVSGJ51NtbFoUUx2CX+sG6ZtS14EkMFwlD
 MEcf7oPFqS6YKSeFrLUSydmpVgTpFOw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfXwVUccaO8L5cU
 DGj1/gMmWO6+qlhXMdd5aSQiixrphkVAEwaXjmzRBgFv5xnB6dD1i2UASLGKYTsrFC6a7b3T2r6
 0SWZzDDxxVGM39cMAJrOWy+PKqfQ/YUmJTyyVGoGI2owaOr7CAVLivVlEdxS7Z+zcintLe12T+9
 qInfRDZ/7IBEQGiuE42BWvmX4blwct1i9gQHg3E/q+MAMmm+ErhEm+0kWRiFhzNg8oJPgR3xZHM
 xSIDGelBzyBXzeoUsDHcx59Eng3YbSVO5xE6ACCO8F6vZmGfVsq44Hl/8FoldB2plLFOyNoYJ2C
 FM/Lz1qPKAUymVu9DOhCb3eb2ZV9gLUbE588tdAj53mLvj8vusMZFCiuCLB3fL87DUktIVUHY+h
 jzubF7cu1e5V4z68IPOAekyA/kQCBgb9TObSH3lENvCZt8gUGcWS2CpCMhGEcc+1BUQVLOByYOv
 4vJfIjM0pfcE+vX0CjQ==
X-Proofpoint-ORIG-GUID: nDY5qtIHAuBcaqLTDFRS2EwDdxnb14I3
X-Proofpoint-GUID: nDY5qtIHAuBcaqLTDFRS2EwDdxnb14I3
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33d3be cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=20KFwNOVAAAA:8 a=MEap7TFmD-h8dawPTwQA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062

On Mon, Dec 7, 2026 at 2:51=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> Set in the core pmdomain framework a sync_state callback of
> dev_shared_sync_state() instead of genpd_sync_state() for all pmdomain
> drivers once all consumers of that device have probed.
>
> dev_shared_sync_state() is used instead of genpd_sync_state() since a
> single device node can be a provider for several kinds of resources at
> once (clocks, interconnects, power domains, ...), but the driver core onl=
y
> allows a single sync_state callback per device. Rather than have each
> framework install its own (mutually exclusive) callback, the clk, icc and
> genpd subsystems all use this one shared callback.
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>

FYI, this looks good to me!

Kind regards
Uffe

> ---
>  drivers/pmdomain/core.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index fb40827895df..737ee89f849b 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2816,7 +2816,7 @@ int of_genpd_add_provider_simple(struct device_node=
 *np,
>                 genpd->sync_state =3D GENPD_SYNC_STATE_SIMPLE;
>                 device_set_node(&genpd->dev, fwnode);
>         } else {
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>         }
>
>         put_device(dev);
> @@ -2890,7 +2890,7 @@ int of_genpd_add_provider_onecell(struct device_nod=
e *np,
>         if (!dev)
>                 sync_state =3D true;
>         else
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>
>         put_device(dev);
>
>
> --
> 2.56.1
>
