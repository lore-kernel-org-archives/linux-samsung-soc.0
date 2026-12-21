Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842158;
	b=zEmpx4IBVmu2B/zLv97oTK5Pq0drpuOvpvYEGRcrgoz2XY5L3VBze6qSJxbCvwPznHZo
	 IWv2VAlUiiIjyQguuol0biU8v3mPbmrX62wm4wDkEmFbNbsh+KD/tS4ouRG6Sgk3y5eeA
	 h92mVVEokjREqYfXH8h/hQ/2aTOnkFqL5kcQn29kbN23vGWAJV2zelBbfipiJMxCfww59
	 gibDEQivr8o3R3AKn2Qdfi5tabLanVoMU58m4i/veS5I00Uu5pic2qOuFGtU0LgfigMwd
	 Q/yrgee5bIy/f74blJYlR34xvBmHpa2VYENoN7Uj2F9K5v1M4roWKd2a3xF8sr4WT9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bddCaLmn1vIpsVJFs1FuwLPa4416n9Hh5yCXw6PgxZ0=;
	b=OChQjVxjFk6O/wKRLwFu1U3xHI1n0SRjz9c+8BK2WIp9uMi5wQHykTNe+L7z9QX6tUr+
	 MBzv6+A4JYKXjgg1AV3a915vtX4dGQ5/UQG1Gc4f5L65QnZ+UOBIJFLDQ0psDxOWQzQ2W
	 YxGcFAenz3bgdbmSFZb9297oxnHXUOhOIffULlKjqWuHl9QxXyygobE4RYybPPXneKZE+
	 fKaHFpINm61/SK6y4YfC58ht+Sl9Wo2O5WsCGDIS0wBndNwMNinxMWcjI918YpOtsc+VW
	 1Xf1THDrJoJZNNSgjdN6N6muyGdzG2z3Q0lpJZ4n8Ksau4n2grtQ/aV/nBvqjH4Z4zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q6O+KAHr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIiG33Bk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACE3606A33B
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 08:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ACE3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q6O+KAHr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIiG33Bk
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p5Pj2421057
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 08:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bddCaLmn1vIpsVJFs1FuwL
	Pa4416n9Hh5yCXw6PgxZ0=; b=Q6O+KAHrWibR8FfsEyP+wcnNaFKXFpwvviHjzV
	CsUxzVaN00RKpHleRCVw7hXdT8L/M3XKSaBsRAZMLwbbF9d5Z7IBgCQG3bl+OSHC
	DagryUJ+QgIqo99i9G4Q0SGGRN6oviUXjXTywzaVZAZXERViHAMBBzC4iBaf75IJ
	IGT8Dm55Udi1He3xdeInTsN8J5Vcep659LVg2NAQ6SC0ycd2ZbhNHzIF3+OB3jLC
	y5khzOSV5jBAzqA+WyCkuhJWnUl6lmdd/+GdUxWMeednGZevpDp2DSKRlVdIOXj1
	LasFN88KfIDHBYGMHwQyZQvKWbZCZOVHN8cRkIKCc0O5XfQA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrcyt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 08:35:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9534bc86563so229058785a.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 00:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842157; x=1798446957; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bddCaLmn1vIpsVJFs1FuwLPa4416n9Hh5yCXw6PgxZ0=;
        b=RIiG33Bk/OcoNJW60VcIY4fQoFeYW3JkqMj6zHswM76NOl6ECACgwB7wpFZLG8Sqhy
         kSHcsVXD67Z6fpLHeobTGWq6OkH+6OAHBAYoQH4pdhI1ZryapGvBtZoWHK03qxMEHgjq
         PpSpnL62hJbn6+D40mjz/DOk5XS3G429Zp9oisltzaJuM870OQHL9X+W37lPrskH2Bx/
         zMXovhmZ4jYWfJJxLcfqa4rmNXriCdaYrQ+I50r+gpUME6p3aQOuyUD3qoIzBdCeo32x
         lvSZhtKU1B2X1J7pRW9jQUB888HmSQiMl4GL4oqw1/I6mFd7N0/2udQ8lJ7Wdnldwzoq
         CrAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842157; x=1798446957;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bddCaLmn1vIpsVJFs1FuwLPa4416n9Hh5yCXw6PgxZ0=;
        b=I5VnwJdiLk0q+MHGhZfIjFfaX9hJ3ozOWw2S8QkJoP7prsZlpfJAXqminnHQmU+cp2
         sI5FyNPMYfx5P0FEMZyIlP9J6jkMD59uJSxf+pkxGrkn5C6FstaAs7lU5o8hFkeiOfwe
         5FYs98AU0En0lbcaG4Ba1DcbbuUE3uRwgqJ4uQuFa1XZlkAkMaTXdEUmp3lHvakgKfau
         jC3JpFJU42dMbrzxRiRsZ1/7/bKinZGsQAe2DwC9eAneTj0CPVB2ngjNDmOIGMBr4nP+
         1yb6WaXo2cQkAfPL8LPhkN64cz7kecpTKpyDW+HenUZVnf4G+0Pi3wruQjGLefdbkIWW
         FvsA==
X-Gm-Message-State: AB4q+uEhcif/vQQ8Pmc9SewtwMIh/JbFa6MCpi4rhgb+wP0CVSWcKyo5
	9cY+fdg8qc8sH7hVRjxQKWHkCRfum6Kvd7yUUDJ0Ozy3UwIQ1390pySG3dFbtYoRVg7/Lg80f0l
	a2ddTaya9EGpJKq37kW8Y7q9g/ebmJggGvUe4sC+irZlWBjkqnvm/R5APqvF3RdUGCha1lR/G9Q
	==
X-Gm-Gg: AZFdTZdGj/V3KZfDFQ1+elSFddSM9EdouTFzFMhbJSGherx3Jmoopm2K/T4uOcajPGN
	t+rEBY5J/tiegrsTcfcwG4Ty+Ha+pYBb2PzhlmqVhCQMSPpqlJeQcfoho7y+zQIYV8WSStP0gUQ
	y2nhwsnIAnGu1ImJJPOcr13dPVbgh1AsMwiIDkLyKtMxHkooEdr25PN6JPnUd37yNhZsqEjT6P4
	j67v7R+lENSRLs0VrTjaeAnKRKMlGoM/Ep+MSkHSiexgteE8vKxoahHRqrRlRuPAs+UIiNsKb/j
	jxO07SsPf7H6fYGMu/Uk9zfiVlHAtO5TLwQQw4hufRV/ZPDbGnajBkg5n/oq1XuJBEUSEChIVau
	MU/IqDjnarKT6bJpZzAo7B6bV06Yw4JQZyteHh3l5qptWXgNJmyWnIbqAp0Z/LpF1Jx0PN8sG+g
	AWIpPL
X-Received: by 2002:a05:620a:4594:b0:94e:ec0e:b508 with SMTP id af79cd13be357-951dd4c0e37mr1322958485a.22.1797842156825;
        Mon, 21 Dec 2026 00:35:56 -0800 (PST)
X-Received: by 2002:a05:620a:4594:b0:94e:ec0e:b508 with SMTP id af79cd13be357-951dd4c0e37mr1322955185a.22.1797842156300;
        Mon, 21 Dec 2026 00:35:56 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:257:2932:4849:da9b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ebeasm153644366b.78.2026.12.21.00.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:35:54 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH 0/4] clk: samsung: Number of clocks cleanup
Date: Mon, 21 Dec 2026 09:35:42 +0100
Message-Id: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz1iqLcHAVVCHkBgwtGkVQ1UJc
 XcCjG/4fwOTpGLQFBsk+anpJ2ZQWYAfXRwENWQDP7gmZkL/mtHc29Y4YEwnDV0nnihU3LsAufw
 m6fV/XdvnbVu7SfxyrmDfD7zKfY93AAAA
X-Change-ID: 20261221-clk-samsung-nr-clks-abec11d52fad
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1138;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=10p48pqvpXGrXgEDuzv9lnh105O58Qngctu06MNUqog=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKOTij77dkqdN0Vgm3tEmaOu3kgzpo+UOpNmFI
 RVoUCLRAI6JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayjk4gAKCRDBN2bmhouD
 18COD/9GoOH3hsn6TujubIzaDcpzQTF6GieQ2wWSQbbhqEi9+mDp4gRP9z4AmJhXZPeyl4JDqvC
 UrKQWS4z6Ww/89XHSnrbEZQ+jHc9i6bz+e1VLqMDlmKjDYySd4z2s0sN+NCI5o0qiGslAyfeISH
 tntS9rV7nEH5mltK7jMYgbygG8v57LOJDAbcXtTsUdvCxIjLKxp5xedC+VxJwZFI5aB4csjZOvt
 Z8Ztp2Qb876nMIGR0lRnyFtMoOmtmVTmfBTymSuNl0LwXVHL1+N792XQVejdaFz75ekVVc81py3
 23kr0eV2GAjcGbDr5erHsFM1CQ6xjqrrmiEr4QXG3+e9G7u+oKgrex3xmAoQV35J8xydv+9dI/a
 KsJU0CswacrvahmoDbIryd8RN4sgXnG5ImbvFT4F+M2xFcqQMJ6Ej8tl0i8A133umytETEVALm0
 u7XH5bZKPT2khpS9MnMNmK2CjDKzU1W3/o2fpnZ3kQVAAN/Hbc4QOzxkDM09u/6SeumAREVUOJY
 jdnvQRVLUhFQblIFwVuplmEHLAx6vzxI0JAqHUOkMJfK2bmbCcY35pq1ifr9/cetA2vqMO7mN82
 EIPHIFeaaHWx8yTCYx8diNqqbdfSFnYjPC3Ke+RH1XoeadBdlZMXPLc6uNhwiMasKx1Eoht4le7
 Bkv3bZZiZI3Bk0A==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: QXKRf9WsYX3RkpEZAMQpFmthddMEH35m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfXzxU8LmmBxIGB
 L/87+zjk6gGBKUhDkvo3j2m5qwKfrzc2Ao4GttlJDbA7S3tWkClIGb18MmiRirhKjWmhc8ccLRb
 B1IhCrW8AEYEzi+WbLxQ0yztwgwjYvI=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28e4ed cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=He-TL0Pc1VuDpZjsiZoA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: QXKRf9WsYX3RkpEZAMQpFmthddMEH35m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX5pVmXPMNgCUO
 T8Y7Rnmoa3+IfyuHVKI3AYj6uFv3ZjmBMKApD4eOVaaZwTcJZ38EVwG9pvKJvSDCmZa5efbB9Ai
 AyWUfDiQD9Z3/DoH1LwAC9iR21qQn1trqZr1llxuTxA+FRH87jFBZxbNCPe4ufDXpjXaHCVNik6
 4LfsmU1t5TXbyQEBgepIwO3TEZArL09dPrCxRxRcoiUDbLmzrbjn6W/bK6Bq8UaqAHmGxyQleM7
 NYBSTe7Dc4viW+6qhggmJ8hS1JLQQnbE5eRtpYp/E6dvjAi6WKfHoVw7Fj4rT9T88Lk81OQUoax
 7vc9L61WaLdzFLjvQF26giTL70DieQHuP9SrSAiXE4/Bsoidwt0+oAzJXNLNDG4atIxTM+3z0tj
 vWuAmLjY8Sdsn+oywPPmb34PQqDgmktwjcK6+42MPgOax4UjUCXIvbVoxntuI9m5dBjWff7f4ms
 WaKJANE13fZ3C57oR3Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210024

I removed from the bindings all defines for number of clocks, but
apparently not everywhere. Few left-overs.

Best regards,
Krzysztof

---
Krzysztof Kozlowski (4):
      clk: samsung: exynos7: Do not define number of clocks in bindings
      clk: samsung: exynos7870: Do not define number of clocks in bindings
      dt-bindings: clock: samsung: Remove define with number of clocks
      dt-bindings: clock: exynos850: Remove unused DPU_NR_CLK

 drivers/clk/samsung/clk-exynos7.c                  | 35 +++++++++++++++-------
 drivers/clk/samsung/clk-exynos7870.c               | 23 +++++++++-----
 include/dt-bindings/clock/exynos7-clk.h            | 12 +-------
 include/dt-bindings/clock/exynos850.h              |  1 -
 include/dt-bindings/clock/samsung,exynos7870-cmu.h |  7 -----
 5 files changed, 41 insertions(+), 37 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261221-clk-samsung-nr-clks-abec11d52fad

Best regards,
--  
Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

