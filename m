Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891911;
	b=pi4WEG0pJ3igIs8Nng+di2FQkCRvu6AEgk3EkBKlSZNCsnJXjamQSA0VteANx/gd6s0m
	 cp/iph8qt9iPa4VoTqIdwEAQMTWi9MdV/lfewqWVolVgyne//KXpn++WO9QE61eHWcVM8
	 FLb0AmevmAFAkmN2G2+k/bUDklee2SqRaWkWetVpODW7q1q9IdbrrmWhDhTmQ4T9S5FJ6
	 OvrRNHOW5PGEvctBpDPiJ5AQVJlfSBCEA80e1wSdd5rNm0F30m2aZjzEUcrHtMm+EM9Or
	 Xg3hqpt2htCVgf1KIAb1I+o9RUMHwEbNdYH2PU+3h95QUwPW3+2saJf/HgMKm+3PvUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891911;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=CVA231nk6MlScBSX9rGcn2LJ04acMAQJPqHcQN0UF78=;
	b=c8GsxAZUX/K3uSsGfx5B1OK7KafcviM7oupo5TxsT06fvQxYbvF39arawnAsxDBtcgT5
	 ar5A1WHwvzEkEe9FHqSJRkxEc/HoD3yHKPqagMzO3Yv8HvfD1FKoV8mfpbppSIk/5V83H
	 c92bFk/29p7/p00MpEnOFo0yLCOHdMmj2BA0YqAgih4f2QReBXOLESFmLubOrgm6L99My
	 hq8MPXdk+cMa/3HUrB1wS3AEFkHIjogejpSJxXdGDST8Ot6A14j7Z/2Vb/Ajop9EKx6vp
	 YeIYMShMR3AQuyUjSzi7S7LMKw0RaZPOeP2Ljoit+XsPIXD2SJQJdD40HKeb/v3aWAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b="FeKxm//2";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=lER3R8A9;
	arc=none smtp.remote-ip=23.251.234.1
Received: from e234-1.smtp-out.ap-northeast-1.amazonses.com (e234-1.smtp-out.ap-northeast-1.amazonses.com [23.251.234.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E49E606A31A
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 08:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E49E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=FeKxm//2;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=lER3R8A9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796891910;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=CVA231nk6MlScBSX9rGcn2LJ04acMAQJPqHcQN0UF78=;
	b=FeKxm//29eCBdY+nYpv0jW/espyIDRqgbSM9nsVfkZEVsO1NCJKPYRguY/jPUx4p
	GFiixg/FNxTu5/E+LfW+Mp88WHxKlMLA/NDpxGJPgHK8XTWoqhdBLhwF3qo3+USR0AX
	YMzCTxSDOEEmtp4/I4MSa/5/1mZW259LMeoyBORg4KKktnck6KkMVkhqnnlexQaKmNx
	yi87AEeo6WmQGD5llobLEEb7AuTB4JB8TO5yf8kX583hXqZHTT/Jxf6TfJXoO0tWOMQ
	Wdni/xVB8ANVhZtGL3eqOEJmNuOHUetLcUHBg+wrupV85kFMbPmsO9k76le3xfoiCqD
	f/cHnATCQQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796891910;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=CVA231nk6MlScBSX9rGcn2LJ04acMAQJPqHcQN0UF78=;
	b=lER3R8A9SzGIYxkVcHgB6L5XKQ6rHZX4jbARdAJSRBKCxW/RFDses21xO8ivq1R6
	Fy3DrBjLjoTfE+dige3zqbU6RVGhk0uqPdOXLMxxVdAZGYk+4cKvYXYEGWcqGbEyN0n
	HMr4n+hynxQKbXIAfEF2N/17z9i/14JiJ0SKTJ8s=
From: Customer Care <care@chinamailservice.com>
To: linux-samsung-soc@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8C=E2=80=8D?=
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f1a9fba-990cf0cd-5267-4caf-8824-16723775bf19-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 08:38:30 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.1

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8D=E2=80=8B
