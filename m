Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753611;
	b=bDBY/sPnoCpkluVsOXcVOmr4fedCUoCvO4o9sbhw3m1H2J9cvL566IkxFmKu67Kulqfm
	 JKtbBG2SbZ8wnLTU3fG71zS2OOwW7dyl6FzfHYtFafDnBRQDtk9PtTceMPv6cHGVA45GD
	 V8x1n20mICAuNNLVAz/Wcyco4guIPBW3MUcnEY1KjndmmV1i1MW3Ui3eUtpZxbTS9tXv/
	 hcHIg0Xn6cxPh4O5WJu/J19yAfNjWOLoyja+yf13OHB5SuLXSm/KJNLYQ+Mttj1Mjedsg
	 wSgm76AEDYFXV/AjbfXACBLB4yz9XpUGxIpm3YBHDGP2ICF98ei2YBZHJQ2gUsVC66w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ak6DNbhhTrK+dbsS0lOaLSpPvmmCf2Cdelt2dTygRfg=;
	b=MCBp6ES6WQphodGUmi9mrrLZ019bkw46q7s0ZbmqIjHMRATD2RZ+vj+rRtLIYqeIQ4ra
	 THYJFElo6Ha6BB4g1knKhFWl2wQuPdoO9Lz2MJ0arrgaKTOjClg7aW+mJV19Dox2hrhfV
	 FbU11RyzDoW7aeASBX0TLJtN5bHKh4iwLEpx2ZyG3D/jxwNSM3kUL56FON4X2xtamqhpI
	 V9FNGRolI4875qAikkEsFrE0oRKDDkD9M+vKrohWMPSfjV3TbdLl8LKF/XyXbHwPBRsng
	 YKTSr4Vs5vTE3uVgriveLPZ5HWa5U26oivsRoOq9uaiyhlGrwdv1FvR/3WgqrcSd7vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjfVONT6;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A2D606A31F
	for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 21:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A2D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjfVONT6
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38adbe81e8dso9957008eec.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 13:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753611; x=1799358411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ak6DNbhhTrK+dbsS0lOaLSpPvmmCf2Cdelt2dTygRfg=;
        b=bjfVONT6Rt+1VeBoHhwOi7mso4QS0R5BzNT4OUz0MfVdW7eOVCwR3hFMdsZzUIc/4a
         SQwnVYMj/8UVAkrJIfMI802CjOsn2jamn+qis1W5Zbcs98stc8nYEdw+mVG5Lz73nPIp
         RdPi/xcU2+Ei/43opeIXzQd5G4dUwXQEDqkZpudUqPqe4yENlZWniga9p9JC33WtZKtq
         ESCE432Q++wQlT8vUvUq+/6OIqCelg0JONGbKlABwemgBNVemOxsbRGz3CxtSMyPEtfM
         p/ZBXaNxHwKOXqx+5s0H3veFLx4B8XvCdCSndg3aiBnxM2KVnmbvRyMPO4aUxRc7HtaY
         8/Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753611; x=1799358411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ak6DNbhhTrK+dbsS0lOaLSpPvmmCf2Cdelt2dTygRfg=;
        b=ufKnGO7i2DiLWTAUjxYV5wYKG9T5ER+cAAx0VxcoRdglbrGF3iMK/06RQbQcOB9ooX
         cniDE6/vXEtOGA5XuL2VOuZp61YLii7emMBhWv9mfjEgToMa6ZH2o3WNtftmeAHXcaKY
         FtOKkfGw9MIYih7vOGE+MDr2Weyo2JDYRq/g+zyoypA+o/isIh6Bt5L7HwAlSAUPwDSa
         uqJ8B4lcw8HA2o3nRBhY8sX0adIo+4A6ABbMloowhF3MhC/lZMYNgNGeHHwoMoaaT+zJ
         sfCpLJJ3jNyq4SdESTqyJqiImUx96CRYcLFZUQaFYmXbBb/Trhgx0Q/OxXtP+hYsNbgj
         JMXQ==
X-Forwarded-Encrypted: i=1; AL+hErEwuwDIkiuJ2C5CEbfcmkG//Q8dRvA2bJithF87t4q5bWO+fIIDXnm0hO/j0flWScSwef6Z7fb1U2h1GdDwHXfNyQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEAcP+RV9JNNtgikuXdyLoPmLS5u2PhXNdJ60wAZjYnTm6G3aNo
	DHWYeiFcZn7S7HGcucWWUrJpxkVi/yWclrn3Ad41MXerBOuesaOn7E8g
X-Gm-Gg: AZFdTZejMLmsH7TBJr0ORkqtG1entfDJuI4bQsOVFjya2d4ExO8EcJ1zLZwJeTkWxn0
	yX/266WLjb0jfZ6p5m9XR7wsQCIVeyLW6JfKWtueRUSLfRxfkJLI5tzVc3eNTA4S29l9M2xIvNg
	BtqPq4tkoAOQyvM2vBRRXW2rhTh9LyzagH15Rx4agTs2CGoJyolIW4roIPVNXGZGIKe0rozfZ3F
	wRJct1HBtcF/JoC3MEJw5CpRFFJaVop7VwNs2Jd5Hh8EroBikmgbe18omgJKO0SoVAdsnrbhRAP
	HtWwO4d/m4u8bAyXiQeHHHXWGkT93LK2aJLV845QUOrKNM7S4LBraOvYf3i+ZqtXEdMsVsDk+K5
	LXdEQrrBo7cnlz/DfzrIhlclw7nEsce5S5muvvVVikXmL29n9sNiu78nAn2V8mv5o7ZrTKoE/3H
	8n5TaHw2MYa319VMaAWVJd93itG4yBuqsHMmAOchSZyRU8Va7gnkoT96U+/nvue9ktX7lzI1T8/
	zig7cTKsTMNzgRMJte926OF/a8gXNjRSF2ANDnJU61FicvuWIOb2LfqB3dSTkcviP7J3KQvDcM1
	OZIEeoYW3Q3pQnmToEkHZ9wmcm3anYKyLfE=
X-Received: by 2002:a05:7301:6448:b0:376:b957:bfb with SMTP id 5a478bee46e88-38b277e8cacmr45612362eec.17.1798753610565;
        Thu, 31 Dec 2026 13:46:50 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm78443785eec.23.2026.12.31.13.46.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:46:50 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH] drm/exynos: fix G2D teardown after component master removal
Date: Fri,  1 Jan 2027 05:46:43 +0800
Message-ID: <20261231214643.3341823-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231202931.3226161-1-0xbeac@gmail.com>
References: <20261231202931.3226161-1-0xbeac@gmail.com>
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

Hi,

Please drop this patch. As noted in review, moving DMA unregistration
and cmdlist/runqueue teardown breaks component rebind and introduces
ordering bugs that need a separate rework.

Sorry for the noise.

Regards,
Yuansheng
