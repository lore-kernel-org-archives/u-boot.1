Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07C060A263E
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 09:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jpw/GUej;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jm+I3gPE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R4xedd31
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 93A3F60649;
	Tue, 15 Dec 2026 09:48:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sXG6nK2ob2CJ; Tue, 15 Dec 2026 09:48:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B79A606F6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797328082;
	b=YliikgaLyAGrwwnTkRS2R/dsI1zgWbf9i/eUldlRuHDvKX4/JO3jydZ8iFg1JLynQwx+
	 dHC2gMxcUiecake/Of68GkvAtbxNbo5d64l+4RfFSh2NIyOcy/4XAiUBbwDsQPBm3Bwp+
	 tp73p/I8JCHSHJwKnlRN3VRjPG2CkShDkfXacV/u17d0Xu/InUxKqFg1+xVe4O82UdmOO
	 BLqjaGqbLjXYCZfZoZq80zXcR8YnUcER7ZlvE0g93XX05U3rm3WfZmONWLSuYOsJ9kY2F
	 hJCI1t2Z6Bzt6t0EG7Cd6OxvWgNAQ3TXRXjghQb6xyVCISkpCEawgAXXoOZeVX4H0/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797328082;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=408oHqUlx+VGC99szG3Mm3sE870Bl5BL61z744doTyc=;
	b=GZKUPZ2gGTsyjpLXII5TdFUOgjfND5YnfMBnl4l8zxqOHVL3zrW1nrCaCvKfXju24ZCm
	 lQql0ueN4M5mnhyngJocRhsA0uW44yHmlsStUJXz87GBe+iQY2GntlRgsybM+BZNaHFDx
	 g46mJbO+drnOcOLz3Y6166gC2CKRMRw7cggT+Quqol502GhcZT4KBuaVbfPfhOV1e3Ugg
	 uBVFgQdveXI3PSMRyk4OaAdziMwSUPGJ/1Cq6QiN61K5Ntal1xdDJ/CsXC/+DYALng99D
	 UOQ7nS4AncDiCsceA2w1hCOQRUBeSjkfxbJpNvOIvSln032x5R+T2MhmNMSN70Sspnw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797328082;
	bh=408oHqUlx+VGC99szG3Mm3sE870Bl5BL61z744doTyc=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jpw/GUejKpSgGyfLVEc9tMFjcLUhulAhBxNkx5uD4YpM4MJbGwyYeigaVjNPPaTj9
	 l5Wo/DWq/anJCbHBmn9VYKFJJ3oXSjhiVl5nDKWltbTsL6FPsIIhy1ocdUHZe3HWC3
	 r0YCdkPCnNy6G6ibL8lbfHXBuOydkc2a3Qz+mWrF02X+wmGP1ZRi7RXr1se1dSqZhD
	 vmO8dDd5d1nmqIsAq3peGEfQkP89R8/y6XqtNwdYyxTJM05MaTW3NKhH5bkcI8lMzO
	 aMD9pGso5IbTOQz6yk6MGL6YJRxp1Yc9tbP2bU4OY9LnQX7n/RhSD+ohQZfed+YMcn
	 LyuCwm+1W8w2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B79A606F6;
	Tue, 15 Dec 2026 09:48:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 70F9D25C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5E7664005F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:48:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TcLrWfKVD3bg for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 09:47:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C812E40042
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=Jm+I3gPE; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=R4xedd31
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C812E40042
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:47:57 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF8xS1w3215731
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:47:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=408oHqUlx+VGC99szG3Mm3
 sE870Bl5BL61z744doTyc=; b=Jm+I3gPEz3WqJhKnpvsnSmMDca5EoCy8g6uBDg
 MAvDc90+o5CWcGZ84qq9W6vqF2hlqCOvi5zH56d2hspAnGraTudbGnXC+LvDxfRD
 YTn/3zzyTND3CHOxtNOnoh6nZXzC8sEpcFn4UdUfaqsSPd8OjZ0bHApwGqnHPPh7
 JhF915wv1jcR0uAAzGiKv4DwuIEAAJi9Om7l8UWynXL25hXD6eAcebD4EaCUUgSp
 AIydN8lOHI1cdCcqnpjvUcymSfb1tXUvgjjHe7s31jDLFuy4uxtaxmaJJ03doykz
 8n1EOTL79SELDsu9Ui9tOKYwlPN3Pe34qhMHFsGxz4Pys3WQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtjhp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 09:47:57 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b42ebf632cso528328a91.2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 01:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797328077; x=1797932877;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=408oHqUlx+VGC99szG3Mm3sE870Bl5BL61z744doTyc=;
 b=R4xedd31GJTOcXiEeXmSsoJwbIZI+AN9THm6NdOUHMsK7hGl1AmNSNqDZFGb2YwzAD
 k+C3TW9XtmHN7x9OE5c2XCXUb8e9jgJVe3IQHz5yk8hG718r/yAWuCgVq/3CmLtAkiZn
 W3yi5g62d8WPfwxQMc3trg22LBCZ3848TxyHANooT+5/+ms/cTHvzaa9dV37UzYFoCOa
 ZegOqF6vhoFURqdz7H9h51fZdVdgsY2c8EnZDT0zfGwJlRFOn9XlnFSoI5UZHC2FVYRB
 Pv1v/Vs0LE05gOIfA5MyaqUeXJ+vGatEcGKQxvpNhZvtH+0LW4rkEZGEmbzPPkO8xp/B
 aASQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797328077; x=1797932877;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=408oHqUlx+VGC99szG3Mm3sE870Bl5BL61z744doTyc=;
 b=MB5HIgkLrtJpL+9lFgzJ1Dxyb57D5CWZMpwGFcuJzvuaFjitQQo3CeEHqa//nXk+Be
 vGyHs51Zi5X54TV9E86ofQtWvRU1RO8Pjo27RlCoTf4ezOzIr7iMvdhiNvE6DaN2bcJ2
 9vjhFJQYhFXMHRR8hfc421Pfkw2zMflHF+BsYUbumv9D6r1ZlLX2kS5xYZ0ef6otDZEG
 CcuQsxAjWqr+hlA4AWmwtyv0NHnK5N+oN9SKitrLdyN0ze1u6tsYmVExo/dvC9GF6Jtw
 y6zsraiLWJlK75yjbhcihEhK1f10dAB/OZgP6EsYCxh8iFFAnx+OzRYFSg4Vhjw48lJ0
 42ig==
X-Forwarded-Encrypted: i=1;
 AL+hErESor0yNliVEnmESfTO7dQB5ERp6j962XtYOdv+kxTJOZjIhD+4g1A3prta1FKTF+YW1zGGqis=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFZDv3DzsUmLDH7kuOdrTESbZDtP+Ubb1khuZfLbZW1ZyS9gcKO
 OZUUOjVuaiEGSKBaxE4TbcQr9r24IrTki6FxyIj9CldVe4bA+DdlLoNZDL/L2XXxLcRvd5Ki58g
 NsY1dOvgGLw6E+So+B67Wkm3vlqqApCgGTAmb8phfzyuoTtZGxiafiH57gSllzT3sC8SiZyU=
X-Gm-Gg: AZFdTZcjLbftkdPULf1+/8E8gYGLTnyml4/1E82tKUyWNlBg0ymFxu3Jj2cKXkSWa0C
 h/kNMa9JiG6QVTS40Ctkjo8DieBDwThAjYytez4LSkMT+utShsIrsxul5ALVEmD0zJlYbr6NwrB
 bAFmzRzY2TQ6DvgHQM0yxUyu4D/EgH3ZLYeGl3roMcMVqLWXukJm1xMIslJ80Sg/FNnE9fX9HX2
 yEiieCMUm21nMAxtX4vP4y0jyot9xRAUWZe2q8wMAw6SbSxUQDtu6Us2CCM3dGXbD9J7b53y4LB
 eRREsdFI9XYc+H1ns2gpgTAhoeJ9RcfeUhaEV2xoRQyeRT3LnkGvlJoGG/pEWCuD/2hsq6DX3ca
 2mDs4ROOPZVg1oWwba+k25moKs2yvwaNENckbnb6n3ju/6bzJoC7A/9IChDKSqgJKyQHL0WTxFK
 y2mJ/HqmPam7BUArFR54Hey9fKLX52XXLMMEu7bSfz7oS87WcY+xwF88ypW9hvRz2nAEHEd1t7I
 xYUAg==
X-Received: by 2002:a17:90b:1dc8:b0:3ac:4e18:238c with SMTP id
 98e67ed59e1d1-3b9314d4659mr1407880a91.49.1797328076580; 
 Tue, 15 Dec 2026 01:47:56 -0800 (PST)
X-Received: by 2002:a17:90b:1dc8:b0:3ac:4e18:238c with SMTP id
 98e67ed59e1d1-3b9314d4659mr1407859a91.49.1797328076083; 
 Tue, 15 Dec 2026 01:47:56 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba5881sm3045967a91.10.2026.12.15.01.47.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 01:47:55 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Subject: [PATCH v5 0/7] fastboot: block: Add GPT/MBR and device selection
Date: Tue, 15 Dec 2026 15:17:43 +0530
Message-Id: <20261215-fb_gpt-v5-0-7af8fddc07e4@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAL8MIWsC/22MQQ6CMBBFr2K6toSWaYuuvIcxBjoFmgjFFhsN4
 e4WEnXjZpI3+e/NJBhvTSDH3Uy8iTZYNyQQ+x3RXTW0hlpMTHjOZQ5c0aa+tuNES4kKpTgIrJC
 k8ehNY59b6HxJ3NkwOf/aurFYv1uCMSY+iVjQnCpEVKYpC97Ikwshuz+qm3Z9n6VD1lKEn80Zf
 G1ItgShoQYoNa//2MuyvAFPBBbf4QAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797328070; l=4179;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=Qp97g/DtXybEZQCCvt7R6UT9WL+/Jrjw5E+mqAdYhsE=;
 b=xlOAEwIs6TLGKiNq+VaLxH3DCKHGLf1P9PnNo9cAPmzfVX+oPvZhHEpkjvIzI3n4x/GjvOvjx
 R/qS9+ss8vrBaFcfDQI8d755wtVQjk4H+9g+0jWkkNZO4atWXnN4byY
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXw7rqRwXkmuoq
 GqXfGvn9qLYGoSe9utF/vWKVT7FV9K8H5mld5T4cZUxHqIeW9LFgt+z5YHLPUHDXuA8iJKEcd8y
 9eDLAnTdjkM1SHtXcyVPJ+700PoLvXU=
X-Proofpoint-ORIG-GUID: 0jnOMe1igS7WHLgOhzgtMQCya_pfbpiW
X-Proofpoint-GUID: 0jnOMe1igS7WHLgOhzgtMQCya_pfbpiW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX59asIOh18eVW
 UlNKugMLZaTB5ivu01bkVDvdThTlgx++kmVXdwYlpj7auZg5/ANqgP7fhFh4q6cP/MIMp018FLo
 S4OSFLSaAaHI3wC0qujPQQC6yyBn3Cr0wv5SqO42NJbFQnFnnOQwKer1PS+G+989PVuz6Z7j1k0
 ZRHoWmsfvrAT93t+7Lk/91ETM1gfHrHP9895XzGthXaEalt/C14Skp4ap1q+8T4U77Jd9qTl541
 ikfxbyMdkrgHMwnTZShhN6SJItikcWH79roVTGNqUKcj1zTeSxNWGD3U23z1Ic2iCf3FCThEBkA
 RhxK4rkoguWwSLX/7yG25CyRTQATYsGWXlzKgLMJxT75oMxJPOtnx+RW4fypmuFiDo1nX0w86IV
 k5gVYAHDwjf2K/j9I7osSZZRTDEqo1IPvh7rn4ZUXFAugYkVnjTDxUKXHKzWjIUIJ9+fwnws/U6
 l/g0JRjS5u2sD/0g17Q==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b210ccd cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=4jTMW6JteTqhnkpk/0HAEgArVtw=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=wsYwsNcuOGaYxUrR6zcA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
Changes in v5:
- Drop the switch back to hardware partition 0 added in v4, as
  blk_get_dev() already selects it
- Only parse a name as a device spec if it contains '#' or ':' or
  starts with a digit, so names that aren't found no longer print
  "Bad device specification"
- Test fastboot_is_dev_spec()
- Document that a name starting with a letter needs '#' or ':'
- Link to v4: https://lore.kernel.org/r/20261214-fb_gpt-v4-0-645c4b448c2b@oss.qualcomm.com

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

 doc/android/fastboot.rst     |  41 ++++++++++-
 drivers/fastboot/Kconfig     |   4 +-
 drivers/fastboot/fb_block.c  | 163 ++++++++++++++++++++++++++++++++++++++++---
 drivers/fastboot/fb_common.c |   8 +++
 drivers/fastboot/fb_mmc.c    |  45 ++----------
 include/fastboot-internal.h  |  18 +++++
 include/fb_block.h           |  54 ++++++++++++++
 test/dm/fastboot.c           |  82 ++++++++++++++++++++++
 8 files changed, 363 insertions(+), 52 deletions(-)
---
base-commit: 6487c50b8a40f2668ab98a892b9300ad5c181f38
change-id: 20260427-fb_gpt-86d7d6595dad

Best regards,
-- 
Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

