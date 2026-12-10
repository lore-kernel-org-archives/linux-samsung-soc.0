Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902721;
	b=xnkDvIAIZzk/U/ssaJg9vHFBMWXkZEk7sO7ezSpJUFNnhNRdnrrpX7DoMWJwokDivxjT
	 jrKvdN8O6LR/Vlwm4tLmSv3+HGMt7KuStr/SAR0uuaRlLpZKhtxqB/ina+k82ZsXDW9GP
	 4Dp+MON9R+TPgdYX8dOTEaqHn+Qp8A1WIShfBIGF5iGzWPINSc449Rjy3+fS3uCxGdfdv
	 OPKSamqCEczqV/iA4CIFeSjveb6lJQ18WrK0UuZLMS0qcnMxbexQzLbQib6OS5V0bvl5a
	 vs1zvaB3sKkR6i4i1dUW1je6vB7tt8avYoNoPUfE3hr44goRktVx/WAsPOrodLKoZxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902721;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=iLh66Mt5tLhYOCVShAlUvhUTwVOzCLHjxjvI1UpPpbU=;
	b=waR4fBExDucA4l8qIevPXNMJLX5sLfZndvLXhircARpSe+T/MO1TJZ3dzyEOs7IypeVk
	 N98Z4u5UoELwa4iqNzbGBj82YykZp22i6Kl0hUq807ZSfXSA1Z1pKaxubInuloZPAP5kW
	 OF3NtpmiMbu6dfTCAxCO2VZjlopECByrRQ4PXJj2/1yr7WcnOv7p5fr8kK36K2bpFGnJA
	 6LI4RM0T/hPMNnLIWLmzJodRXdnIFCD5Ye4d44gAKO19OuGEgbPJuDYi4HDd+UEKRqMPY
	 PeNJqD5B4n43yDCM+UxWWrSvWpTspFJyUNVmbtUuMUgbr9gC9/jfN3ZUnhBXz2/y+dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=BcG+t7nu;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8FD606A31A;
	Thu, 10 Dec 2026 11:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=BcG+t7nu
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70751f401;
	Thu, 10 Dec 2026 19:38:34 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: krzk@kernel.org
Cc: s.nawrocki@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 0/2] pinctrl: samsung: Unwind EINT setup on probe failure
Date: Thu, 10 Dec 2026 19:38:31 +0800
Message-ID: <20261210113833.117434-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa25fbf7d0703a1kunmea708dff8fb74
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHhlMVkNDTxpOTE1NHh0YSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=BcG+t7nusin/LRn2EtKsZvbX9WQ8nd8U3jBU1K+HPFLmrMqR/mKjmbXvJTnMrjrboVklCqzvPBeqG8WMQ0IWjPBOM56KCffkGM5YIACdeDHYtP/6LjzfADa6PHBG9bpOfkSGGPjyaG/WQ/5Ps9uy+7klrnnjJePuhJNoFXg+kJ0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=iLh66Mt5tLhYOCVShAlUvhUTwVOzCLHjxjvI1UpPpbU=;
	h=date:mime-version:subject:message-id:from;

Detach the chained handlers before freeing their data, then remove
the S3C64xx EINT0 mappings and domains.

Guangshuo Li (2):
  pinctrl: samsung: Detach chained IRQ handlers on probe failure
  pinctrl: s3c64xx: Remove EINT0 domains on probe failure

 drivers/pinctrl/samsung/pinctrl-exynos.c  | 10 ++--
 drivers/pinctrl/samsung/pinctrl-s3c64xx.c | 34 +++++++++----
 drivers/pinctrl/samsung/pinctrl-samsung.c | 62 +++++++++++++++++++++--
 drivers/pinctrl/samsung/pinctrl-samsung.h |  5 ++
 4 files changed, 90 insertions(+), 21 deletions(-)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
