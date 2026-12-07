Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727C8606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 12:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ip9g7tEo;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eCcCAW9q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CaIkIV/P
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 49AB0606F7;
	Mon,  7 Dec 2026 12:37:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id owRP6m3d0oib; Mon,  7 Dec 2026 12:37:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 49725606A0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796647071;
	b=mVCTlaZbBDbMWXQdSab0BmjS3KD8tGFFheYQZG7RV1ULGwLqsXUVz//YHhsQH0GY0K62
	 5ZHc3mHmEjJbidREK+l3a3QP2fE1r9pAPKRgYksmxFxe0iUPQaheqJNnv3WcnlBxNWwXI
	 Jwh0W346P7S2MZfE0Oy9NNHvrfwzSGR4A/nof/ssAEEy1IK4MSGT5Ctvx9Iq3eJdPYUxy
	 NNqNj5wH10PUziQ55nJbiM6dK8Ay5CGPZOMD0nZQgXMp4d2ooNgxzEnxdfnkyvfKDYNpo
	 GzKIkdlFausS43z4ARi6LS99j7UfLKuNfe5PohnmelLBI584AKl5LoqhmTDokEliIqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796647071;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=cjPz13K/GAibNlOeggl2UCw0z7gagGB8S0v95xMD79Y=;
	b=bycj+RS+BN/MqxJ238JnRtqPzNGNY7UiAMoM6cWFTdCyaz1Y7XFz/DjLRzG++lmiqcVn
	 ED/1nRUYhdKE6UJEWdT7RcHuTWhaAUF90yjo5cOzfzz5QJi4d+ysfvUBQX7qMjaDx2aP5
	 bJo3EoqITqipWm6MvYk2sXwGbITE7z29YO+nfL4PvmEKWWaM90yZxiCqr2+t8eWJ9aQxI
	 8ds6Oi0wcnkftAFDRh8gCTmzE0hsIPNa13wFWIsibeuqTsh/obMvlanWWml5skURz2e8I
	 GvRXXVfbu0vBsd51f0MX5VSFgLME+Wig8/bCxHSkJz8vMHFWuG8j420NgxVmDHkg44g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796647071;
	bh=cjPz13K/GAibNlOeggl2UCw0z7gagGB8S0v95xMD79Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ip9g7tEoQqvyEgl0Rc/DrkYtvm1aeP7MDvKlloAFkip8DXqr9MG68qGG9FC51y8lS
	 o+Hc+X4P1b4JmOTF3ePM8jPSnxI2KfcsW+Clzn/RFeDQMrF0USCKAOXRh6W9KCnHyF
	 ekLrTXZ+qLK1MeV6BGIYDuLRI+xJDoLAit3F+RMZmeeg0W/AtWLW+ajg797uOMN5Bc
	 PthmtjHq5g9wDg4hiBSy45Vi0++uQZkWKRoo3ixHWaE0UYsAtHEP/687CWb9qrjhmE
	 NOnWaZNe6V2dsrMLramf5ZZE7ZxpgHs9O3g9JmLw6h5+d4F9cDGP9fTACaPnTRhuaa
	 FNgW8d3jnALPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 49725606A0;
	Mon,  7 Dec 2026 12:37:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CB64625C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:37:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BCEC280F2B
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:37:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LVZEI3DDjHm3 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 12:37:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D032F80F46
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=badhrinath.s@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=eCcCAW9q; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=CaIkIV/P
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D032F80F46
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:37:48 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AR7ZZ840467
 for <u-boot@lists.u-boot-project.org>; Mon, 7 Dec 2026 12:37:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 cjPz13K/GAibNlOeggl2UCw0z7gagGB8S0v95xMD79Y=; b=eCcCAW9qG50hnU7f
 lOxH7zxNAh3l8u+JErxPNuabqMfbgD7clxY0R34H97dJOlIff5Cl7xbOQLAxFW6k
 0iN1xrDDdg3LQPGTB0uV1e1UMe8w+HPp+2bJkA8w1sbuhaOiMB2rWoTu30GCTCH+
 MWVUwtql+Ua4JjlclNE+YBhBVShIf5MyP8yz7GZ7k40dETOsfT4dnmz5yOQl1fAq
 EaHzBZxGBn6APZJ58OmmuKBI8tVSqmwQ3N8KSgvdJ7E45ptK6W0KKIfFLhOBBDvm
 59n4PdUXsZMvPg7nHKYJnWA08/x2ne0EO+Fk0xexhg9DEM+gBG2ciyQ+R6xC4k5v
 Cc97Ww==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9hjaw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:37:46 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f05c68629cso31568105ad.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 04:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796647066; x=1797251866;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cjPz13K/GAibNlOeggl2UCw0z7gagGB8S0v95xMD79Y=;
 b=CaIkIV/PgTuz4mcynEq0pqJ5mgJ8EAloFVpZMNPhtrS56t2RQCZ8XtlLMCP7SfcmZC
 fYY0hGXQf8hpsX7E7fNTRceyJG0mmHu9ipT7rFuK24UWvkY+taHk1knu/Y4N79sh8mDQ
 dD3glrh8sGecYGSprc3Hcqo9F/Z0obSiMGVrg0SLceMtFr8pz+4lbMLYbygDAw+q6qCC
 nAh+G8h78i4M2QTb92q0S2kikadC9XNmgGRk6yoKmdr04A9bhXagSi9rO+WNDc+g2tRV
 +Y3hD1F1gRAFF8G+Peqz8dS4A1agmou2C8uZBf6ahiTCeDSFmiMneRriZKdkFH2rP4VP
 cT9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796647066; x=1797251866;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cjPz13K/GAibNlOeggl2UCw0z7gagGB8S0v95xMD79Y=;
 b=D8aR+QcpNzKT/17VV5ZHkF09ZFub9GkuAvmONboQ5he2EdEInmVDIqlcYbqmtll0o3
 IxrWYBdCLj657sDs0RvMT7DW50DGe6vgcP0p4YCBQrIFWU6P2YQD6V3kYAyGX/IYyTw5
 jnLvv9G83K7+0cwBHXsVJsgjKp2ijoAYTJcXw0qm90ulMW43PEKuTdx15l0YCC42zL0S
 CRLQDo5DqjukEowCQk0mJOPNcekeeW7y+rE2GGsTy4P5sIFJd4jjNWLORu/S73pYo3K3
 7DucfiE7nGPg4WBX+6Fqs/9egR/qv1RnGF3FxEqkCKmklWbtXrhHuykFXBqGOCyag0s/
 dKhA==
X-Forwarded-Encrypted: i=1;
 AL+hErEeKMIaYfsDkdwUnHwYgMXmD8vuyI1ziL4IDtzGNshXG71Ip43mPVCrXc8vxBaUmkJgPT4J+T0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFRPcQEd/6RvplQJEH0fSkI10pvyDTVk4/POnt1RxQIgtooK8Uf
 MpoxqHkvCCi8NmofRXSXtQiO3QCYViktXi325dNKjLz3pPFgd4TGz3wPwZ/TinpQG8rtyzS3zWF
 upE4na+k7ZhwyGzQ2oD/1L7191qv25VklR/iIFL7jWG0R0Q7z2PYkGL2CKD/rcwlRDr4Y/QU=
X-Gm-Gg: AZFdTZfh09oU50WX0SB4OixeEttT+JDcQxsx9En3jpi6pCsE8p/IJ8I0Dw4UdzsZoJ7
 Q8OSCJ/srjHvilM1aeVWsR+Fev8RGxuT0dXKoAQsmWGKix41kQtwugFSReDIiNiIxcwDp+oDg0A
 vRJB8eMLY06t6sHV4KdMjnck2O1IllmG27U8MKqdgS295KumwH9XKpAlgzvC9BhioYAr6hrSzd9
 N6JYUpjBpifdnGaTTTOsjiEAP4ycfAOpENjvzVSd18sD645Z7s8rJpdcsr5GjVDNfgC69O+DjNc
 5Os+NuXJzZOyLqfRADhPc/ZqiKJftPt4A/wdNstneNM8mCGbczMGgXrey+erwCfk7drW95BNkFZ
 IFYrHtU1ZAXSsgnnx3g/Vfvk2F2QRujI5bU3rZ6OtStoeb1TReuC12hj5qVyQiDlWFwdBMwx6Gn
 ycHZmjcHlY2k5DdiT4RKbfCLE+rElV4qPF9mo4wyYANUMp1nVPYSVTpnXPNR1ogiQQEUH6Jw==
X-Received: by 2002:a17:903:1cc:b0:2e8:4040:792b with SMTP id
 d9443c01a7336-2f1ba16efb3mr102719885ad.22.1796647065835; 
 Mon, 07 Dec 2026 04:37:45 -0800 (PST)
X-Received: by 2002:a17:903:1cc:b0:2e8:4040:792b with SMTP id
 d9443c01a7336-2f1ba16efb3mr102719505ad.22.1796647065343; 
 Mon, 07 Dec 2026 04:37:45 -0800 (PST)
Received: from hu-badhrina-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e830sm50129815ad.3.2026.12.07.04.37.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 04:37:45 -0800 (PST)
From: Badhrinath S <badhrinath.s@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:07:33 +0530
Subject: [PATCH v10 1/3] clk: qcom: Add initial Clock driver for ipq9650
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-ipq9650-v8-v10-1-29f1e63cb1d7@oss.qualcomm.com>
References: <20261207-ipq9650-v8-v10-0-29f1e63cb1d7@oss.qualcomm.com>
In-Reply-To: <20261207-ipq9650-v8-v10-0-29f1e63cb1d7@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org,
 u-boot-qcom@groups.io, Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Biswapriyo Nath <nathbappai@gmail.com>,
 Vitalii Skorkin <nikroks@mainlining.org>,
 Johan Jonker <jbx6244@gmail.com>, Peng Fan <peng.fan@nxp.com>,
 Jaehoon Chung <jh80.chung@samsung.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Badhrinath S <badhrinath.s@oss.qualcomm.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Erikas Bitovtas <xerikasxx@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647054; l=6522;
 i=badhrinath.s@oss.qualcomm.com; s=20261106; h=from:subject:message-id;
 bh=JS8Ysgy87RomwnCJkudxzr9WDguX4qoro6J3qaq6GAg=;
 b=58sGH9Fsuv3Sn3C6qxmgcdE2CMPGM7DxrTItwbypG+K4+Vww38Bnl4kZj7EmBG/42+fdkbLjy
 cx79l6JrFWMChzefFx1AFRcUvPttD6d6Js8YmFG/Xp7Gkca6/dMP6BK
X-Developer-Key: i=badhrinath.s@oss.qualcomm.com; a=ed25519;
 pk=ZJCDwDnSPTkkqcC32xlBRlzhvdSO5FnWlOjVr6IVBGQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX2rNjU2F2nXiD
 kQ6SRiarDR6vIjPICyU2ovnLueb8lAb4A8LDZgMFGCPftDGJC6pHg0KvO0M4REEmc6tbM2R+hLU
 uWKbgxWZWvpajHB6PEJF0pVwJ31R0fO+bC9On6OpGgW2Wz6NI4YXNLzV8qOiiwtqoAC3NIB3VH3
 qCwiBXaDxA4hlxChI0NPbO+mPHzd9yI1nESu0lq1IbI6YO6EC4yq360nbk4hZpa/4hfEVLP1Thk
 Tco1SolFueI+QUFZChLo9CG2ouY5zmRZvMA358R/uCYeJGLx0LRkeZv9X43wOw8yc8nwjiBOwRy
 MHcGQZfp8cZ80h/4KxmnFMGzxtWKrwRTbicZzbcJPaGbC0QlvqQuCWhC8IIl7PM5cjH1zPTvcdU
 GPrH3O+yqHvsAHiunpyyeh4F16Qiv8fPmqUIPet05RAMjM11YxH/gd7MuWGvotA5MV85GUc/Wwh
 i99QCgqbwdgzr2bO81w==
X-Proofpoint-ORIG-GUID: 2pT-0iOHSvq0R29Tq7sFrZQhk7Tye08Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX9kQsI63mWycI
 o6FY3hAm+PyeRZ30w6AzdvOaStCGtWDkB+OSCTeALvg0zQqkDylsW/wZl1ljahgXXNT8smmTXeU
 /1d0R9W6+bMuIePn1XObsmzvtIhD+Jg=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16a89a cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=80Y0h6D7KdPzqAkMEUAA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: 2pT-0iOHSvq0R29Tq7sFrZQhk7Tye08Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040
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

Add initial set of clocks and resets for enabling U-Boot on ipq9650
based RDP platforms.

Signed-off-by: Badhrinath S <badhrinath.s@oss.qualcomm.com>
Reviewed-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 drivers/clk/qcom/Kconfig         |   8 +++
 drivers/clk/qcom/Makefile        |   1 +
 drivers/clk/qcom/clock-ipq9650.c | 150 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 159 insertions(+)

diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
index 0d8f5028a4e0..1198e57f81c5 100644
--- a/drivers/clk/qcom/Kconfig
+++ b/drivers/clk/qcom/Kconfig
@@ -47,6 +47,14 @@ config CLK_QCOM_IPQ9574
 	  on the Snapdragon IPQ9574 SoC. This driver supports the clocks
 	  and resets exposed by the GCC hardware block.
 
+config CLK_QCOM_IPQ9650
+	bool "Qualcomm IPQ9650 GCC"
+	select CLK_QCOM
+	help
+	  Say Y here to enable support for the Global Clock Controller
+	  on the Qualcomm IPQ9650 SoC. This driver supports the clocks
+	  and resets exposed by the GCC hardware block.
+
 config CLK_QCOM_MILOS
 	bool "Qualcomm Milos GCC"
 	select CLK_QCOM
diff --git a/drivers/clk/qcom/Makefile b/drivers/clk/qcom/Makefile
index 73cafc3f938d..30929a76abf6 100644
--- a/drivers/clk/qcom/Makefile
+++ b/drivers/clk/qcom/Makefile
@@ -9,6 +9,7 @@ obj-$(CONFIG_CLK_QCOM_APQ8096) += clock-apq8096.o
 obj-$(CONFIG_CLK_QCOM_IPQ4019) += clock-ipq4019.o
 obj-$(CONFIG_CLK_QCOM_IPQ5424) += clock-ipq5424.o
 obj-$(CONFIG_CLK_QCOM_IPQ9574) += clock-ipq9574.o
+obj-$(CONFIG_CLK_QCOM_IPQ9650) += clock-ipq9650.o
 obj-$(CONFIG_CLK_QCOM_MILOS) += clock-milos.o
 obj-$(CONFIG_CLK_QCOM_QCM2290) += clock-qcm2290.o
 obj-$(CONFIG_CLK_QCOM_QCS404) += clock-qcs404.o
diff --git a/drivers/clk/qcom/clock-ipq9650.c b/drivers/clk/qcom/clock-ipq9650.c
new file mode 100644
index 000000000000..cccc750b9f9d
--- /dev/null
+++ b/drivers/clk/qcom/clock-ipq9650.c
@@ -0,0 +1,150 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Clock driver for Qualcomm IPQ9650
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <dt-bindings/clock/qcom,ipq9650-gcc.h>
+#include <dt-bindings/reset/qcom,ipq9650-gcc.h>
+
+#include <clk.h>
+#include <log.h>
+#include <asm/io.h>
+#include <dm/device.h>
+#include <dm/read.h>
+#include <linux/bitops.h>
+
+#include "clock-qcom.h"
+
+#define GCC_IM_SLEEP_CBCR	0x34020
+
+#define P_XO			CFG_CLK_SRC_CXO
+#define P_GPLL0			CFG_CLK_SRC_GPLL0
+#define P_GPLL2			CFG_CLK_SRC_GPLL2
+#define P_GPLL0_OUT_MAIN_DIV	(4 << 8)
+
+static const struct freq_tbl ftbl_qupv3_wrap_se[] = {
+	F(960000,    P_XO,                 10, 2, 5),
+	F(3686636,   P_GPLL0_OUT_MAIN_DIV,  1, 2, 217),
+	F(4800000,   P_XO,                  5, 0, 0),
+	F(7373272,   P_GPLL0_OUT_MAIN_DIV,  1, 4, 217),
+	F(9600000,   P_XO,                  2.5, 0, 0),
+	F(14746544,  P_GPLL0_OUT_MAIN_DIV,  1, 8, 217),
+	F(16000000,  P_GPLL0,              10, 1, 5),
+	F(24000000,  P_XO,                  1, 0, 0),
+	F(25000000,  P_GPLL0,              16, 1, 2),
+	F(32000000,  P_GPLL0,               1, 1, 25),
+	F(40000000,  P_GPLL0,               1, 1, 20),
+	F(46400000,  P_GPLL0,               2, 29, 250),
+	F(48000000,  P_GPLL0,               1, 3, 50),
+	F(50000000,  P_GPLL0,              16, 0, 0),
+	F(51200000,  P_GPLL0,               1, 8, 125),
+	F(56000000,  P_GPLL0,               1, 7, 100),
+	F(58986175,  P_GPLL0,               1, 16, 217),
+	F(60000000,  P_GPLL0,               1, 3, 40),
+	F(64000000,  P_GPLL0,              12.5, 0, 0),
+	{ }
+};
+
+static const struct freq_tbl ftbl_sdcc1_apps[] = {
+	F(144000,    P_XO,    16,  12, 125),
+	F(400000,    P_XO,    12,  1, 5),
+	F(24000000,  P_GPLL2, 12,  1, 2),
+	F(48000000,  P_GPLL2, 12,  0, 0),
+	F(96000000,  P_GPLL2, 6,   0, 0),
+	F(177777778, P_GPLL0, 4.5, 0, 0),
+	F(192000000, P_GPLL2, 3,   0, 0),
+	F(200000000, P_GPLL0, 4,   0, 0),
+	{ }
+};
+
+static ulong ipq9650_rcg_set_rate_mnd(const struct msm_clk_priv *priv, u32 cmd_rcgr,
+				      const struct freq_tbl *ftbl, ulong rate,
+				      u8 mnd_width)
+{
+	const struct freq_tbl *freq = qcom_find_freq(ftbl, rate);
+
+	clk_rcg_set_rate_mnd(priv->base, cmd_rcgr, freq->pre_div, freq->m,
+			     freq->n, freq->src, mnd_width);
+
+	return freq->freq;
+}
+
+static ulong ipq9650_set_rate(struct clk *clk, ulong rate)
+{
+	const struct msm_clk_priv *priv = dev_get_priv(clk->dev);
+
+	switch (clk->id) {
+	case GCC_QUPV3_WRAP_SE6_CLK:
+		return ipq9650_rcg_set_rate_mnd(priv, 0x04004, ftbl_qupv3_wrap_se,
+					       rate, 8);
+	case GCC_SDCC1_APPS_CLK:
+		return ipq9650_rcg_set_rate_mnd(priv, 0x33004, ftbl_sdcc1_apps,
+					       rate, 8);
+	default:
+		return -EINVAL;
+	}
+}
+
+static int ipq_gate_clk_enable(struct clk *clk)
+{
+	const struct msm_clk_priv *priv = dev_get_priv(clk->dev);
+
+	if (clk->id >= priv->data->num_clks || !priv->data->clks[clk->id].reg) {
+		log_debug("gcc: clock %lu not modelled, left as is\n", clk->id);
+		return 0;
+	}
+
+	return qcom_gate_clk_en(priv, clk->id);
+}
+
+static const struct gate_clk ipq9650_clks[] = {
+	GATE_CLK_POLLED(GCC_SDCC1_AHB_CLK, 0x3303c, BIT(0), 0x3303c),
+	GATE_CLK_POLLED(GCC_SDCC1_APPS_CLK, 0x3302c, BIT(0), 0x33004),
+	GATE_CLK_POLLED(GCC_QUPV3_WRAP_SE6_CLK, 0x04018, BIT(0), 0x04004),
+};
+
+static const struct qcom_reset_map ipq9650_gcc_resets[] = {
+	[GCC_SDCC_BCR] = { 0x33000 },
+};
+
+static struct msm_clk_data ipq9650_gcc_data = {
+	.resets		= ipq9650_gcc_resets,
+	.num_resets	= ARRAY_SIZE(ipq9650_gcc_resets),
+	.clks		= ipq9650_clks,
+	.num_clks	= ARRAY_SIZE(ipq9650_clks),
+	.enable		= ipq_gate_clk_enable,
+	.set_rate	= ipq9650_set_rate,
+};
+
+static int ipq_gcc_enable_sleep_clk(struct udevice *dev, u32 cbcr)
+{
+	phys_addr_t base = dev_read_addr(dev);
+
+	if (base == FDT_ADDR_T_NONE)
+		return -EINVAL;
+
+	setbits_le32(base + cbcr, BIT(0));
+
+	return 0;
+}
+
+static int ipq9650_gcc_probe(struct udevice *dev)
+{
+	return ipq_gcc_enable_sleep_clk(dev, GCC_IM_SLEEP_CBCR);
+}
+
+static const struct udevice_id gcc_ipq9650_of_match[] = {
+	{ .compatible = "qcom,ipq9650-gcc", .data = (ulong)&ipq9650_gcc_data },
+	{ }
+};
+
+U_BOOT_DRIVER(gcc_ipq9650) = {
+	.name		= "gcc_ipq9650",
+	.id		= UCLASS_NOP,
+	.of_match	= gcc_ipq9650_of_match,
+	.probe		= ipq9650_gcc_probe,
+	.bind		= qcom_cc_bind,
+	.flags		= DM_FLAG_PRE_RELOC | DM_FLAG_DEFAULT_PD_CTRL_OFF,
+};

-- 
2.34.1

