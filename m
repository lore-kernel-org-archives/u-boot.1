Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B88A606A682
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rVpju9J6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORKPNim7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVZq48tC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B3C1D608C0;
	Mon, 14 Dec 2026 17:07:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1GlXqjj572v3; Mon, 14 Dec 2026 17:07:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 98710606D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797268045;
	b=foeDM0CiFPVnJ1tnhYHt/P5OtVrmk47bpr1VK0C8nW50ClJefOGhGFMOevqf/VrKHI5L
	 CFXkdqxgK/x+0zfsu4d1lI+E3PfxUA4h6qvn3pRccemfwQCzH4oBmQvGDj3UZGQ1xrooR
	 q3ElG7iDW918nV9jerpGmAWD+UOyDGiAhohRkkaB6LiQU105ybCInuFiuxuOmFpHXoyb7
	 77/7ML8lX61ga40qzIvnzqp0QSFEGus/sZLAM8sgy+1RbXTnsPSKakSeiyxt8yS/MfFS6
	 wAOohcn6BxLNgvJb0iksDkMCEBtRUynIvGDroD1qAa4ok86Jm1AU1135yzjOipVlCzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797268045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=coHroumi1rewPMXP8m8YPp9vr5BscosZ5YiX71AGUv4=;
	b=lKqm5F3W/SBPIfidhI646b2blcQTeM3lcnuRzLZBzFztI5bJlSFT9VvVdw/XlDq96q1Q
	 uZYH/oX/o6RYyCaFx85CptzyVjFRsqNwx1NucVGkEM1ksMpOetLJYUmRINsEWW1BwoSas
	 CgxDnAXyayRyyIWt5vPU2SbztnutvFM5tWKVosGCmmuQR1dwOJcD7iWHgHnQBqYmCmv1X
	 +Jwk+EMoznnujpGX05LnL+Cbcc+XZ1SQkdOyjx8p+D5h1nwAJtbLvldZCVYZeLh0IgLp/
	 EfiGMpC+iY39Ll8ERnyd1iR4k6mMvUgELY6AXvuwOhVU8KQSAO8iwajhZEcW5F3jYiQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797268045;
	bh=coHroumi1rewPMXP8m8YPp9vr5BscosZ5YiX71AGUv4=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=rVpju9J6/xC86caiTm8WCANqCVkGxIH0BNeG7wlwrUWm3S71bB+ODbsBT9YKSU8go
	 6XAIQe2Zap/nIppvhrIZ7WKxy1G4ESDXxoG4URU0whfBzPtupe/srIktCa6m2K6Tks
	 d0/HlquHsSywA1MNr5wXBAz2BA++a68NWZ7dUx/DdoHUal4KI8bGbGA65sx+EF1rFo
	 01+Px2/Fo6YXkLscdezABbGkGZm/jJyKYxXJ3fprOlXrE2Nfe2ZF/LRPbWNklsXH8h
	 fbWCEUY9uLgRPoxqsymn5DNbOUmXKj/+BrH5MgP61dd0harlMkAbDAns9rsdkS/VU6
	 s89y9xiI5EszQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98710606D9;
	Mon, 14 Dec 2026 17:07:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 254151BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0A40340131
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TiKbdCRBr1Wp for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:07:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 90EEC40076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=ORKPNim7; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=WVZq48tC
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 90EEC40076
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:21 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGAu5l1862895
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=coHroumi1rewPMXP8m8YPp
 9vr5BscosZ5YiX71AGUv4=; b=ORKPNim7JKSwR7ceSiwB6D95fJU4GWgY3ZjhfC
 u30dQRhVn2sjyaaaRsMI7kxXjf4tW5kz8RROOeQ1XLsrgUb7P5kfVC/iHBPkNzVi
 M2+K7BCia5uk6TAwlgOytI/9tNwHhws+hA14I3YrN/6UHxDXtYQqvHaijCfg0gZT
 JcnhSC27Mq71nE7TDsr0KA67mRngUAHBaNi5Y51Jk6i1r4Rp8uKtdClS1+zDlX58
 +VINd8CLeDOoaZ5RF4kxflkVqrWSqDm4E40xE0ANJIQf3RBrwjMzTwOpeLiPNOL9
 x06dufAZ2Rs1a/b59xomIqpUoh7fTjuC4CStHzlPKuq8Zk+A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f9fbg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:07:20 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b57ee0749fso2171544a91.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797268040; x=1797872840;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=coHroumi1rewPMXP8m8YPp9vr5BscosZ5YiX71AGUv4=;
 b=WVZq48tChfBZi94UbNa+c+zZZwkQQNN0Ccn+ghH4tAGt4F+viWIcX5zv86otUtas5X
 v4SnLb/y/DGRVm/846qlPQ5jNbApVokNwI554cKnsQbysvOp/iYU8UtXYEbSm5FTVAv3
 idToDYiHhg4Q4qsIDPbfDAyLAzhSUGZNL4ImqBMRKjwIyuXBkdMAtEfakIzenJq76Ba8
 4JcHLDVPcbCnyLckkkLIzCc6N1/5+gNGx5TwRalk//3crfHKg2fqooHPBs56vBKl+aFj
 2SWwCrJ+XZdpJadDhwbv0dBIlaPZ2PCiUf2Zd6VN8rSwqI/4ucKzqxkBmBp9drFDBXvm
 fhYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268040; x=1797872840;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=coHroumi1rewPMXP8m8YPp9vr5BscosZ5YiX71AGUv4=;
 b=TNyfBXWpn8uroy27H3y7h++Gc1xyVJe/7gSZGnFaMUN9pLEBPgywlWZQ7DAETRsobN
 1hVnepjtRqZSXTjZfX9wVZitPPGcPPJvf9d0XXKcoQu3AuNKLLk4g+rDkYjDTQ+AI4uw
 EWOtBWkp99Uu+eRft1xDake1BEbU4uiFDmVSlmSUsxJWRwP5qI8MK7zdQYxJEwrcy1S+
 uLWecTb2UZkqPE1Vy2rDgIrfWrYO/AapbSPTWPrX82TfNyR76wQUpbdWXjazhLOeS620
 e2ukBZXO5H5sBfwl4cWZmdHKKMz1HAOhYx4OSpq9ynMk3tO7dt00Qlx7s/ja43HBp3Lx
 046w==
X-Forwarded-Encrypted: i=1;
 AL+hErHzNAClmsJ8pmkUBGSkdF5Mhp9YdMWBujePFMw22yaXgKCPQ/2khKXYFbQu2aolGAjT7kcmzmw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFAmKRkoDNmO4dIf1CHSCUyesR+1NRSUOt0Qsmu7bsGYtxT87ko
 8dv4ckGj6AWhl/JTwgqrcri3k3r8Fph3fdDvOuP65edU8bscueXCR75ZimXeTCHAD/WKO4yvIgu
 0pS/ApgXHzrqgc63+CqEnAuEZwnj6ZbnMn5sVIEYCX4wNzu0AWVNqAocmecQu7AK8frQBSwYzQU
 sjKSc=
X-Gm-Gg: AZFdTZcRjrO1WtsDxTzz1FvRNE5MZ/IxYVJazb53riaTA0zSw9Y3274nUvqAWz5zm2x
 vowF8qpRHA867sjnD4n1oNUOs0Y4TR/pMAFbws/RlyEGGEYen2TzWNgUFW7aeBfUj1gVmLSSz6a
 cwiL/f9NvyxNd2RRzOxCBSdQ18qdaXwqUx4VBeiVoGmsqd/xD+HgibJ8cbmtBwHnYkNbJy+FzyR
 XXxBHAY5XbdYt1mqhssJ3bKZ3WKS2o7dN4yAQ+9rPqPbJHsZDdCxHrNpeAqrWWMPx3/nSeRgvm9
 LO3kGHas4sqiEO/0VeCvQKRNte0hgGU1mzhWFBTkIangID3+bV1htPW6upqbx6CjiO4zZRdUpuV
 +rS3ut3qkCdrqkEnN79jsP2sNvjKoagQY6nrD1ORIHj1dmT8lMnHpLTvsGFrwiGpXVEOug+3+E5
 XmyOeLOXzdHqlzucwSw4uald+BM8uDJ2WeAeAxtAzWMuON73pFNbsIttltfrRJWvziHOD39pKDv
 39a
X-Received: by 2002:a17:90b:4d02:b0:3ac:bfa7:b079 with SMTP id
 98e67ed59e1d1-3b8e9d2cc31mr5518474a91.7.1797268039599; 
 Mon, 14 Dec 2026 09:07:19 -0800 (PST)
X-Received: by 2002:a17:90b:4d02:b0:3ac:bfa7:b079 with SMTP id
 98e67ed59e1d1-3b8e9d2cc31mr5518435a91.7.1797268039052; 
 Mon, 14 Dec 2026 09:07:19 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b5e5543sm822691a91.3.2026.12.14.09.07.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:07:18 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Subject: [PATCH v4 0/7] fastboot: block: Add GPT/MBR and device selection
Date: Mon, 14 Dec 2026 22:37:10 +0530
Message-Id: <20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAD4iIGsC/zXM0QqDIBTG8VeJcz0jtbR1tfcYMVxHS1jZtMVG+
 O5zwm4O/A8fvwOC9lYH6IoDvN5tsG5JUZ8KGCa1jJpYTA2sYqKqmSTmfhvXjbQCJYrm3KBCSOP
 Va2PfGbr2qScbNuc/2d3575sJSmnzJ3ZOKiIRUWrTcmbExYVQPl/qMbh5LtOBPsb4BYyTcCujA
 AAA
X-Change-ID: 20260427-fb_gpt-86d7d6595dad
To: Guillaume La Roque <glaroque@baylibre.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 u-boot@lists.u-boot-project.org,
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Carlo Caione <ccaione@baylibre.com>,
 Dmitrii Merkurev <dimorinny@google.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Julien Masson <jmasson@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Simon Glass <sjg@chromium.org>, Sam Day <me@samcday.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Francois Berder <fberder@outlook.fr>,
 Vitor Sato Eschholz <vsatoes@baylibre.com>,
 David Lechner <dlechner@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797268033; l=3611;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=1iL/me30p5H1GuZz1cSH5oJzFKaGtbXqYFK5KY6zmh8=;
 b=EuUFaDK+OB7FOgOBgd2it4p3q4zHympKESaUIfOnLfpgEisZLBtev210mYkpR/+f2zEeSKJos
 gdUQlSzEAJfCa+SdhGFSdD7Sd57LNJjhOXmEeHcxSmNjPxGin04Fa+3
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfXwgtDtMzFEFn8
 ja13WOaITxy+lAyuh+Y+rY2zu7R+8MFmDH0DKQIogiMl19uzKENfSD0mO0bZTWdSShoAoVH4uay
 Tnl/NGIlcJQcrQp47CrEwkHQwpaICkAYbiKC7n1r+WW0Ywds4IUgpyUJTAYg+Mm1ovJxlgMh2oe
 6x2MyjXAiATvhjKKOVakqeOVCE53QN7gQmcDm+ztl9VpGfbVaIuNNX/FAfFW+Nf96l12N+Js1iv
 1XgFvsRlVpfYe4Xy5ni41m64fK6yM6xTnM374t0q3nG94iidP7xBzVn5AtWJzLTy3NXSTpuvDIa
 AnWE1zQilmKDVs73Ev7Aleh0jHJX/SpMGaccYS5GxIU4D9mPS+GZzr+3MMABPW7GeLBnW3Fn4Jw
 8Z3q4uoC4gYeeBx0B9VMIBzt9HSa8RDGtV6FXbE1D0VBIQuDL3XyAL3iP6ZfT3EYZ0b9dr27+7p
 xxeOCGyQHJBuUmgktSQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfXxCmmnN37PGdl
 xuBSaI0X4H9Jb2WkwgyfQ5aXOW23zbKwYIMzoC9/48oEHM5SktoI+gh1lmfk0ab26D6WPoEdoYO
 g1xSq589hXT6zKX/5OX7tGm6u358Afs=
X-Proofpoint-ORIG-GUID: 2LsFZlN2lvdwss8ZjtXWUXZbHxhnlO09
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b202248 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=ezAFo02oZl_BJRULyA4A:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: 2LsFZlN2lvdwss8ZjtXWUXZbHxhnlO09
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140068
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds GPT and MBR partition table flashing to the fastboot
block backend and lets the host select which device on the configured
interface to use. For example, with FASTBOOT_FLASH_BLOCK:

  fastboot flash gpt gpt.img        # GPT on the default device
  fastboot flash 1#gpt gpt.img      # GPT on device 1
  fastboot flash 1#mbr mbr.img      # MBR on device 1
  fastboot flash 1#boot boot.img    # partition "boot" on device 1
  fastboot erase 1:3                # partition 3 on device 1

A name without a device prefix, such as "fastboot flash boot boot.img",
works as before with CONFIG_FASTBOOT_FLASH_BLOCK_DEVICE_ID.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

---
Changes in v4:
- Switch the default block device back to hardware partition 0 before
  looking up a partition or partition table on it
- Split the GPT/MBR helper patch into a pure move and a patch that
  shares the code and changes the messages
- Document that "<dev>:0" selects the whole device, that the device and
  partition numbers are hexadecimal, and which interface each backend
  uses
- Link to v3: https://lore.kernel.org/r/20261115-fb_gpt-v3-0-7ddd7ef832f6@oss.qualcomm.com

Changes in v3:
- Rebase on master, which now has SPL fastboot support
- Split the blk_get_dev() NULL check fix into its own patch
- Use '#' to select a partition by name, as the rest of the disk layer
  does, and reuse part_get_info_by_dev_and_name_or_num() instead of a
  local parser. This also fixes "foo:boot" being taken as device 0
- Pass a block descriptor to the GPT/MBR helpers, so fb_mmc.c keeps
  its DEV_TYPE_UNKNOWN check, and share the validate/write code between
  them. Move them to fb_block.c
- Check the interface name and the device prefix in the block caller,
  and report an invalid prefix instead of ignoring it
- Add a sandbox test for the partition table target lookup
- Doc: use sentence case headings, cut the duplicated GPT/MBR text down
  to one example and mention erase and partition-size
- Link to v2: https://lore.kernel.org/u-boot/20260427-fb_gpt-v2-0-9e7fe3c1649a@oss.qualcomm.com/

Changes in v2:
- Separate adding device selection syntax and GPT/MBR flashing support
  into separate patches.
- Introduce common helper functions such as
  fastboot_flash_gpt_partition_table and
  fastboot_flash_mbr_partition_table functions that can be used both
  in fb_mmc.c and fb_block.c for GPT and MBR flashing.
- Link to v1: https://lore.kernel.org/u-boot/20260410-fb_block-v1-0-68f0c976fe0e@oss.qualcomm.com/

---
Balaji Selvanathan (7):
      fastboot: block: Fix NULL check on blk_get_dev() result
      fastboot: block: Add device selection syntax
      fastboot: Add GPT/MBR partition table flashing helper functions
      fastboot: block: Share the GPT and MBR flashing code
      fastboot: block: Add GPT/MBR partition table flashing support
      test: fastboot: Add test for block partition table targets
      doc: fastboot: Document block device selection syntax

 doc/android/fastboot.rst    |  39 +++++++++-
 drivers/fastboot/Kconfig    |   4 +-
 drivers/fastboot/fb_block.c | 184 +++++++++++++++++++++++++++++++++++++++++---
 drivers/fastboot/fb_mmc.c   |  45 ++---------
 include/fb_block.h          |  55 +++++++++++++
 test/dm/fastboot.c          |  61 +++++++++++++++
 6 files changed, 335 insertions(+), 53 deletions(-)
---
base-commit: 6487c50b8a40f2668ab98a892b9300ad5c181f38
change-id: 20260427-fb_gpt-86d7d6595dad

Best regards,
-- 
Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

