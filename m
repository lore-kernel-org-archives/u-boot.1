Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD41D606A327
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=llmkmcQK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8ysekQl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/tHIQqq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A1437608F0;
	Mon, 14 Dec 2026 16:51:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bbODr9hejD0h; Mon, 14 Dec 2026 16:51:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9085A608C0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797267062;
	b=aJm1DWvDDdyTv9nf/PQKbbqaUeLbqjypPwCf6qc5AANS8LSjCGOl6QHTggWFrjCYg0FI
	 +zk37X9ZG+V1GoXCjWyyiir10eE0y6wQiis8xTcY1WXGuxiYL5mFK1WepgPKZt4Xe/wmV
	 xPpNLqAAebxBEacIJwlI0wgYIRQS4913GC6pW7N9c9AStyDmuMABDudG9lSAJwqp3iBcE
	 Psr1aq1jougA9vlngaRgi3120zPO1/zdfbfOgWTlKFDuESFnFXYU1DdigG7kD6IKiqb7y
	 QdNVdWOP5tpvL8G+lDlAjqz0KEaK/BYQAIqjVJZ/o/AMxxA3tFdUv6vlL7M0TWErZLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267062;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-Virus-Scanned:
	 X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Xs5/2yPYG3QJ06taMOZU8xX0r+KLOQgoPT2vcoywD9w=;
	b=Vplxhsexf+yBWcgbVARl4eKR3FXKMIp8xiocFy49b8Q8L28LKFvPuYsv+1Y7gRCgUbZe
	 CvwQbQnij3v30LPJ9hzGwboPI47Xp51GNGrl/M+xmP4wjIVFPlk+GsLrhAFcYnnMhPE3e
	 wQWX7/5w1rigZVBk9tYzlBOGJheBKp/3OmMcyspV5q1vgaCsBq5i83bqeI6DNRfjlAsLi
	 t/0iP6v+q6PgaTjrqATNHqtjZaorWPccN5TE3JyC3500fB87wqUeNI9W3SMPtDG70ofTS
	 b4t/KeVxfkzzl+pvbBtAiXq9oE64ZhnWYMHHbfG6XUzpk+rbMlihix1dJzSSKNQQgLw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=fail smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8ysekQl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/tHIQqq";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797267062;
	bh=Xs5/2yPYG3QJ06taMOZU8xX0r+KLOQgoPT2vcoywD9w=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=llmkmcQKzyRrrbsRrjRzPrVcDok18XpVqUN1PvNGpc40B7uAPATWsvqxBTZu8XdTx
	 2InoMt/ROjdLoVnd0ZXZG1m/Ulq6wrcmr5V9rkenzNrbRSzloVdshJxxX/8O66Ne9w
	 WzK/OlLPSNNW40K0LgijbWBN+E7DbQK8dqcrhLLVTVMdApBHObVrcvSV5fU9Q6W8Sh
	 1t9IeLr29Z87Hh3qsp7CIKzRcdXmx1BmJPwSYs7Zovv+afx1ltaWP/jeQDlWhTOhYS
	 duhgpM7xDMzTnMykI99Vqb17H7CK3cy85njTR98BX5PNEvYAE0drdP1rFxR/7mX6Ds
	 6dsC/slRboD/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9085A608C0;
	Mon, 14 Dec 2026 16:51:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A01B7111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:35:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8245A60850
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:35:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i9PgC565pusu for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:35:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8E7EF608D8
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=ze.huang@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 spf=fail smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=O8ysekQl; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=V/tHIQqq
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8E7EF608D8
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:35:36 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 03C6D840D8; Mon, 14 Dec 2026 17:35:34 +0100 (CET)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 8101D8056B
 for <u-boot@lists.denx.de>; Mon, 14 Dec 2026 17:35:21 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=ze.huang@oss.qualcomm.com
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGB9Lp3972231
 for <u-boot@lists.denx.de>; Mon, 14 Dec 2026 16:35:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=Xs5/2yPYG3QJ06taMOZU8x
 X0r+KLOQgoPT2vcoywD9w=; b=O8ysekQlgTUJ7lBuv8yBWL5daQ178So343BUMh
 lEHXUkuP0WIpQNGzQLY5CuoBq5o6X8XCxppra1l54gdwj92tq57QWqDnZ8qRQHnF
 4joxvPdR010o4uwAvb2344RDZuPuTt7unhduKgiI39mT6C3TJ56LQZL9/trlqHgT
 bIpL0rR+pDqN3bNfA/LxRtCoyw656UcXTIaYa6Nd2HadZswwiMnoecEaYwp4vaJN
 NCSwqltXK092j9NAoJmdrIlBvdE4uBrqAhrlmkhgRiZ419Dtg4WQXNewiaud9nv9
 0bMXu6XpdEp7NoVeHlogyjV92gnRghWR2URNRJCAwhG4TezQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd99ucm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.denx.de>; Mon, 14 Dec 2026 16:35:19 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-383ec96a7deso6527695eec.1
 for <u-boot@lists.denx.de>; Mon, 14 Dec 2026 08:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797266118; x=1797870918; darn=lists.denx.de; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Xs5/2yPYG3QJ06taMOZU8xX0r+KLOQgoPT2vcoywD9w=;
 b=V/tHIQqq5Jg45mpxdz9qqFThJIN+lefOcNqeoTejQnKA+o0DKPt5i7v4/LxmZjnkxM
 9anIP6sDY1oHTQENUgNxAV8++HxGXKB++vmWroY2JrpO/jua05kV9/aOrZ5IEuH0OsQg
 msVLY5j1Q7xUpaB4kKbzmS8DE1gwarzEeUFJ7EekjToCvkI2xBj2/Wcy/0mzcXYOFAT1
 12LMQaSLQhOhVLTcNZo4ta6aVIi5TIb3Go/qOZ4yThSdnOD9qJ4yXqBnmlNNaaRqNtgQ
 fdIyoAX4F8vAWv4F6dICYimfUnhHkqx7RB0m9ODEX39FvEW0tWr37DjOkSa4ffQCtbog
 i1Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797266118; x=1797870918;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Xs5/2yPYG3QJ06taMOZU8xX0r+KLOQgoPT2vcoywD9w=;
 b=ijeDJpqPQZa2PqJdM1LM0//Khq96WA67lSjJBRqLwfh0dy2mXgiuXedtLSYPP7la/6
 ptc6Zr4qTb5cHKC3SlMyUQql+Vyy+e8YYgfRvnwqHutWAhkV5DKjHrnzx9taCiVH/xgo
 3e2MpfwMB4SGw2sr/HyTjC6z5KRWTPBIjspLTPQRZWkY6s3+NLTHL4ggPGKAQK6lYpx9
 06x/3F8hiNpsUHNVqfS31hQ1BBkHBhpCrcyvgMyRaekfbeJKsM3cGiU4q78X+RCuYc2e
 6t1AETOAIt7wALnUmTosw7y2IKUi0ER4rFzbkcmsAnm+cyxKB7/wfdEqQUHq8gp5np30
 9ZZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGRLGBYvmOsOFpQIWH8MPPj4gSO9CVgCwxw3VuL1jjES8rH+enVnuPs54OfjODNm6a2T1kPO+Q=@lists.denx.de
X-Gm-Message-State: AB4q+uH0AoxbSE7nr6DDd7W8eQN0l5S/dRNjvNn6BxXO9olvCQKavlZh
 2aVrbXFvcSyFs4OTxr9iouOD7pQ6RfRKW0G3epOfTZPCRAEKgnjq85K/UHjvDfl12DcfEAS710k
 GnWIsjGL6dIKPmyUzghItvy2bbrKJ3TMko0maKfP9PvsptGs1V62X2YwB
X-Gm-Gg: AZFdTZedDWdct5DRs4XVJmOQ+DUj4WvWcUrzwZB1w96RqV8ZXb5pr5TZl75/1tZtgE4
 UUIlnkrAIs7lKBb/IP1kBrbaSUYAixyyrMOTTSnD2DmQMdnAon8MTRXcq0ievlg2gmbLsCdBfK9
 OGQddFZt1S3WQRXoE9PyToYPW/tJvENqLt0ynVP87FFxhx1nQJxQnlK3Yvf0N/30gh7qG4mlviC
 Sq1HUoUj+MUdc3xbZsKY00uw60LNGzBA9Y5Jiv/sugJiwOd8fOcTbUoAPKeYkmn4oSH9YAxbY2u
 ZMPB7C7G4zGM8xB6bk4rEEzdhiqN1HxrTHXe6rWg4RzX78cYpdLWSxHJjuuNDdVQN0CuUTZ3bZN
 AojiOdIE2ts9cYyTSOzNDbkKfZFO4r8LG4IEMWHo00w9jL00iu1E9bf5lf3P4ZZ0ks/OzbA8o
X-Received: by 2002:a05:7300:238e:b0:387:3248:15d4 with SMTP id
 5a478bee46e88-389f61e2cf6mr8165245eec.4.1797266118248; 
 Mon, 14 Dec 2026 08:35:18 -0800 (PST)
X-Received: by 2002:a05:7300:238e:b0:387:3248:15d4 with SMTP id
 5a478bee46e88-389f61e2cf6mr8165195eec.4.1797266117500; 
 Mon, 14 Dec 2026 08:35:17 -0800 (PST)
Received: from [192.168.19.100] ([38.129.139.37])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f772f97asm29553713eec.28.2026.12.14.08.35.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:35:17 -0800 (PST)
From: Ze Huang <ze.huang@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 00:34:28 +0800
Subject: [PATCH] net: dwc_eth_qos: don't free a borrowed MDIO bus
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-zehuang-b4-dwc-eth-qos-mdio-v1-1-cd4cfe1fa8da@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJMaIGsC/yXMQQ7CIBBG4as0s3aSgmKjVzEuKPzKmFiUadXY9
 O6iLr+3eDMpikBp38xU8BCVPFSYVUMh+eEMllhNtrVbY43jN9JUO/cbjs/AGBPfs/I1Sma/853
 p1q11DlQPt4KTvH73w/FvnfoLwvhd0rJ8AJPM6ll/AAAA
X-Change-ID: 20261215-zehuang-b4-dwc-eth-qos-mdio-a9a71730255e
To: Peng Fan <peng.fan@nxp.com>, Ye Li <ye.li@nxp.com>, u-boot@lists.denx.de
Cc: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>,
 Jonas Karlman <jonas@kwiboo.se>, Ze Huang <ze.huang@oss.qualcomm.com>,
 Kever Yang <kever.yang@rock-chips.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797266087; l=2148;
 i=ze.huang@oss.qualcomm.com; s=20260704; h=from:subject:message-id;
 bh=ggDbn3dUBIIL0zsxDTi8bIW7f6xKCsKZfl8B0BRZGsM=;
 b=Yh8RSBnkDuzYm2e5YHUBkYNIjv5W0dtZxVEwMggT/nugWJHYUvee8XAKLRpo/eMlPMzi0kgFf
 XK8WBtNG0moBU6UfkQbbg+DElxSN34ssmp2LBGKMky+E2+/jOIVKASK
X-Developer-Key: i=ze.huang@oss.qualcomm.com; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b201ac7 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=dv2lm53mTTgya1ymT83kTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LV4Xwu6lD9oDVIjC0UwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: CgrfxauV5iuAng0qjomWDzzmG2ECU8nj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX+86bv6aDpheA
 Pb8GS3nD0vPSM05N4ruxYn/uvmR1b0tTNRIpLfmKQXwYBbMG5A5j/z/k4g/KVGK1XtgzkXnhOlp
 Ugyxeqn6cEQznfnTJa5/qiy4B5Oo2fh/uu9GCmOnZrK6aFR/WI53PBI8APMJ6O+dADfvFfjng50
 SQEuEev0q7G4xEmHv+IQkkadwfiTAg1Tk/MMoPumNuVX+x2z/1/tA58vFF0VCk6HGA/c2uS6fst
 IyIumzcP2YdldVD8t40oEDI0o1jUoz4wcJZc7VUJaGf4PcWhOZPfc0zedPeWMbQEU5dbE5wYGDd
 ZcXmSQ6vxPiaAnW6Yr5KS5NBLiqSB62NSS0RT+iGFt1X0oI4NUtEB+krSFTsq0UNmI12BkA5Ycp
 J9teHVTKQYm51/Q+8ktCQ2QU+5T+zJE7RXuRrO5c9OSGmohLO8Oip0BmWq2I2aneNrl5B8gQniz
 ab1YRmpphaLtgbW/pKA==
X-Proofpoint-ORIG-GUID: CgrfxauV5iuAng0qjomWDzzmG2ECU8nj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX9jvUiWfkCNpc
 XhFxDxMUboP7mhlkxHf7HuZiuZuCQCnNHqfQv8hAcv6+dOcg2w3ezmDeYsFDJsCqYRm0htcvJX5
 OeMb+1IUMvrxFaNfMVINx4PGxU+xef4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1011 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140065
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Mon, 14 Dec 2026 16:51:00 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

eqos controller can borrow other's MDIO bus with eth_phy_get_mdio_bus().
eqos_remove() unconditionally unregisters and frees that bus, leaving
the owner a dangling pointer and risk of double free.

Only unregister and free the MDIO bus if eqos is the one allocating it.
The same ownership issue was fixed for fec_mxc [1] and zynq_gem [2].

Link: https://lore.kernel.org/u-boot/hs.ZqKw.1dv4GnBQOIK.1gxSwP@seznam.cz/ [1]
Link: https://lore.kernel.org/u-boot/20261106-zynq-gem-remove-leak-v4-1-1995c70f540f@t0.technology/ [2]
Fixes: 6a895d039ba7 ("net: Update eQos driver and FEC driver to use eth phy interfaces")
Signed-off-by: Ze Huang <ze.huang@oss.qualcomm.com>
---
 drivers/net/dwc_eth_qos.c | 7 +++++--
 drivers/net/dwc_eth_qos.h | 1 +
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dwc_eth_qos.c b/drivers/net/dwc_eth_qos.c
index 0f31d646845..013d07c9219 100644
--- a/drivers/net/dwc_eth_qos.c
+++ b/drivers/net/dwc_eth_qos.c
@@ -1495,6 +1495,7 @@ static int eqos_probe(struct udevice *dev)
 			ret = -ENOMEM;
 			goto err_stop_clks;
 		}
+		eqos->mii_owner = true;
 		eqos->mii->read = eqos_mdio_read;
 		eqos->mii->write = eqos_mdio_write;
 		eqos->mii->priv = eqos;
@@ -1533,8 +1534,10 @@ static int eqos_remove(struct udevice *dev)
 
 	debug("%s(dev=%p):\n", __func__, dev);
 
-	mdio_unregister(eqos->mii);
-	mdio_free(eqos->mii);
+	if (eqos->mii_owner) {
+		mdio_unregister(eqos->mii);
+		mdio_free(eqos->mii);
+	}
 	eqos->config->ops->eqos_stop_clks(dev);
 	eqos->config->ops->eqos_remove_resources(dev);
 
diff --git a/drivers/net/dwc_eth_qos.h b/drivers/net/dwc_eth_qos.h
index ba16f1a37cb..b10aa56badc 100644
--- a/drivers/net/dwc_eth_qos.h
+++ b/drivers/net/dwc_eth_qos.h
@@ -282,6 +282,7 @@ struct eqos_priv {
 	struct clk clk_ck;
 	struct clk clk_slave_bus;
 	struct mii_dev *mii;
+	bool mii_owner;
 	struct phy_device *phy;
 	ofnode phy_of_node;
 	u32 max_speed;

---
base-commit: ece349ade2973e220f524ce59e59711cc919263f
change-id: 20261215-zehuang-b4-dwc-eth-qos-mdio-a9a71730255e

Best regards,
--  
Ze Huang <ze.huang@oss.qualcomm.com>

