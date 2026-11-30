Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E376D606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 17:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H+Y4oAd6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mluA4pcv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvSpRQ2/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 72DFD406E1;
	Mon, 30 Nov 2026 17:00:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VuwMvowXmwAT; Mon, 30 Nov 2026 17:00:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B6732406D0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796058027;
	b=AdEc3OLF1EeNIaU+TfoABJsBtZryUHSyAfGV4Np8xd9AWv0D31QpXj+9nbWx4myRzmhI
	 uH0V1E3qVsDGeS9OJLmw/ibnFbudmznpAMqZs6QQTTswktIFRI6aYzEDOoPTaA/IgPvfm
	 5wM3FqjnoYE5uROmoGcS0fFR5iU7rmqmRrvh0KPV35003f8Otq3y1KSgywprJ70rUu0TB
	 qAZF8w4PfqBexcvBSVl1FwMCWDgqnFVkhqBHZ1/YrCC6cYZHJ1sTTeLqPRYzatoT4DY78
	 Gu3BuJsuSYy6FXQ+1iAOKIvtDUGpKUqG2hWjV51cJq3k9dD4NIpi08Wwbkw1+8bzEvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058027;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=oTDkZ06arAY/AGXc3NMQRGPv81feOTHTzcUhyA8THKc=;
	b=IpGDLJkbCVCxkn+XsmpiXQK+fn5wxYvdWOkY35YoCMB6inXYcub1nrho2d0GoZqVcvqI
	 6aaOSLeuZQt/qzNrXJV9nTX3flFECiYDasqS3uixZJQ9SFhB/d7rppAHgw8Q50QyJEtaR
	 gX5yUI5qK/CB/7rlTD7vmzHv8TlPXq9QnpGmEESNZd7lSbh11qYqVornZBtJDK3rQzhKz
	 L9OsvY4u9H4LtHSnUJo/gAmDgRThgGQtb4o80d+hP/2DXD66dHgY6BX8S8TEOwp5tj0Cd
	 Asr2KJLpFOhI+YOidhE15Jhnizg512mBsJJYwOdYshO2Klr3rDQLsHzR7x0bl79OZ0w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796058027;
	bh=oTDkZ06arAY/AGXc3NMQRGPv81feOTHTzcUhyA8THKc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H+Y4oAd6iYyxievNf+c/qz9S2wK61DOKL2vdJ3xu/s+4dK6H14PI8sukR2YjiSLel
	 dFrde2iP3l4zyel55HeksU7U+b9tNJwo19LZR0oQ2eriQfQygcIoex/qL4iqxS6UoE
	 zge9hsU21iLPlsUA2IpPQfuRzPcJJeSE6/sCnDbWqinjxk2x1TdlOSd3qQ5fnCCmFR
	 I7PBr0M2XP6LbZRi9AURkZpda73Bt+NGrB/mbGjfoMOOAVasBtIGNSO0S5Yvc47iMg
	 JXvgfz6Oug7hAuDRfybq7QmtLLyGrYev/1zUx/WeX0Nq/tI2iqK5YU80Pf2ICjB5ii
	 DrDIx8LVjzn2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B6732406D0;
	Mon, 30 Nov 2026 17:00:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 23A1649D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 15BB56076A
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XRy22QpVu67K for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 17:00:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EBF2760760
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=mluA4pcv; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=gvSpRQ2/
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EBF2760760
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:24 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjtZQ4051707
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 oTDkZ06arAY/AGXc3NMQRGPv81feOTHTzcUhyA8THKc=; b=mluA4pcvdMfYC9MY
 cni+8KQoeWiYnPTBRmLr/ErhJxA6uPPUrykU0rtsb4sO8O4849YPbyUm1Om1GRF1
 eH6LPHy1nVWdPlwkUwPyJk8aTVYfyNMTaaBaOAG3BRu1dkneQyn+LMvw2J4uxzht
 TY85Y+K/GI47e5QPRgJFIty5HcypsZFDkWpN7PCSRQeZu2DYRHh/xXInfww0QrpV
 NAkHgJQalZBRlLDqTEqsUDQw3Ycn8R+lbTGhmzrVYh7geTBc/veSKwsKG25OhF2h
 RgBK427mv2dHQHN76/ZiOdjrnzbFdxEmQfJ2PYl7X653vlbBAO0gGIMa7+D/iR6y
 VF/Law==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyhdtk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:23 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b588e4bd7fso6217777c88.0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796058023; x=1796662823;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oTDkZ06arAY/AGXc3NMQRGPv81feOTHTzcUhyA8THKc=;
 b=gvSpRQ2/kWyhl53/lIXXQjwF2WTD+L8KOduEj0EpzjiGDLwGRi1hIB6KJEOATBjFBk
 vZfmVybt2Lr924hubg7l3+H3ANA3Ul6GPXokC7ChlMAly8cc6Eax+yZYTtQXpi23DeXU
 9c3yEph4Rw6PRmmxl+ODDmKT9pAK97vP9LfLHfxhWVtQAjBETQhB8hjTSQ2JAQfCps8y
 PMhv1yd4YFCkb3nPSUKpHRbP/eLFV+Qv8YabNn8SPsqBtGIBPwI+NHHe9iraVhYIomz/
 LZh2ZSl8AcsJJ3gHxBd5hzZ7Eqcb2j50QkbK0kXB7ONzA8UZm42hDTXSIFJ+URgwiUko
 md+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058023; x=1796662823;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oTDkZ06arAY/AGXc3NMQRGPv81feOTHTzcUhyA8THKc=;
 b=xKJ64+AYDx2E1iA94gDS3mwrpyU5D9psBnOj6u97iqVIZ8berWaEO40H4R/oz6IHm6
 ajTA79Op+E1jrIHN/KPVIjtjFMriOyCimzEQ5mQbD9fznEaAuHkm9XikcLi9EbNx97wX
 B2sSCh9SFQXJejWv6S582R+ZJuux7qIQW9MbUuikYj5rZKQx1i45T+eEWQptHXfwD8JI
 U5RJMRvDWyM8UWRsEtiPIQei0UKwOiKH5IyHh4sZ2EfnJzsWGHEcg9QOd3jg4jG1BF/i
 /rrwCvzaTKtZDzwsbH4AFAzHrJAP4m3Sfawie5bMM90kZ9zNPs3jj/9+eyGNdCFZ9eVO
 SOTw==
X-Gm-Message-State: APuU4Z9bt5AYkC6D8ZaDuufq5TUkUnvLtpQX6z5SgdyUWxQDFUkQdmn2
 +qD+L840Q1eSvTTHGLqeDabXoQY+lPpAYHZY+vbDwkMAqlVDa4PSIwueA77mN2yUrvmD3jsaIgX
 5fGbUEpu8Myv38KHCJC2JbBRivN5O2ZvMNmF795+Itf1ji1gHMmoe5NxyKiG4WVJAdIwPh4o=
X-Gm-Gg: AZFdTZckuRVQVrZuYFanu6teWsQax25Jdup9QcStzYowNLkqYqZV8OWfPZ4BFX43fP5
 n32VRooPEGR4BNlC2NH+8qX8OcCCHbwOSVbDJC7744/0+jtfkwtXcRw/ggM7rKHsR052TvbilMn
 n62ptg+Ugzzo3EuoN8VXs3ULtZLnDJDj860uhGZ/hOvuARJWdASm2FosiInFTYd7ndw0estWG6w
 WGHpTp7bc8O4GTNEG5N+BvRzr5pBy3GoFA1HHIFd6H/bb4TFWpkR0pQJwZ+eZ+eUkoNiWb4qiDF
 JWMYNHIxwjCmEz/kxSCKn63WrhN8iJUYZxjFpkxlg07z2DrXJj7SobwVP7J4VSmOTE08V7NW3RK
 2C8vIGfLHeOl/hRGzV5nqvGQRzMVL0FTFd9KQgk+ebkVMeuFVL+bP0atAB45J3NcrRd1NFi0hTV
 iwZ5xI0HtprIlsM+y6iH3ywhGy46R/XJd715CaCP6ik7p46I2oBWhcc1RQLQALsKY2HOpBwDaJy
 vbq
X-Received: by 2002:a05:701b:291b:b0:1b5:3878:a9d2 with SMTP id
 a92af1059eb24-1b5568e950amr28029788c88.20.1796058022711; 
 Mon, 30 Nov 2026 09:00:22 -0800 (PST)
X-Received: by 2002:a05:701b:291b:b0:1b5:3878:a9d2 with SMTP id
 a92af1059eb24-1b5568e950amr28029741c88.20.1796058021927; 
 Mon, 30 Nov 2026 09:00:21 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b556829d31sm128939534c88.9.2026.11.30.09.00.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:00:21 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 22:29:45 +0530
Subject: [PATCH v11 4/7] soc: qcom: Allow RPMh to be built without Command DB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-snagboot-v11-4-913401c07698@oss.qualcomm.com>
References: <20261130-snagboot-v11-0-913401c07698@oss.qualcomm.com>
In-Reply-To: <20261130-snagboot-v11-0-913401c07698@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>,
 Simon Glass <sjg@chromium.org>,
 Hongyang Zhao <hongyang.zhao@thundersoft.com>,
 Linus Walleij <linusw@kernel.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796057990; l=2369;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=shZTbrBrSg8fMhWtp/JqRot0e6casfmNE6621DJTsjY=;
 b=kAZ3udfNPkQtSYLiiDaSnQhlQmPO173AR/a7rfBlJKxqErWMMC36lw5EMnGkSmTyZ21jsb69/
 nohR3tU+IUSAvEl4HrahPsPJtllRDXpTXQ35lifxUZ/vTsbJuXW+5yD
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX60LWwtfx6f/O
 9VDTQ6lJ2/ScHrkMNDZj/b7C8KTADG4A4ULymhDS1ZvwM7nOXC4XodUIFjwahB8S0q6jsG0iXwF
 hnY3SO89BucJiZzVGcwoKX5DzdacoG9XvPqKO6Yq092T+Ax7QXYPvJeq5zmfzSv3eBfikTz+pnB
 DaTlCLyPF//q+JSOVhTJ2uHCdBRwSRbSF3UI0f4gpKBJQbQ6mRvcCNVfsre0UXH5/qta1hB2UOD
 BVaQnC/tSxdytk/yjHbvhSq4sREbWKKYLywluE774SOLs3gUnlUWWGm5ctvMPA1NwglZXWIS5x0
 /RgL4Xgk9M4yRFX/7ijavInFkT0tTcRLvc9w/+MEAECFfwn0zD3SPXkqtBrw6H5ywrqIKTdV/KW
 yCCQDbZ083TtV8Bhi9dWvN9OC1lpwxjvsmQTsEM5YgOKPYHS9Lt+aGjYxQDX6z7nyDZkLXGSguU
 CkVYfuSRU6AYQpxLiPA==
X-Proofpoint-ORIG-GUID: dS-Pq4AMHurEzI-sjA2zvaYlUNVO2xJM
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0daba7 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=JIV6U4gh5wCYVv0GY9MA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfXzuoWN8EgfNgd
 PMfwSDARDQU0QIlQ0Cg3c819aygXJez3h0xpN+krfs3FnmYt+GrZ4RRgt8+QPBdotMpfgiO1Yx9
 3X+Z3p3nqmDSB22EfdHUdK1WuWYvAJA=
X-Proofpoint-GUID: dS-Pq4AMHurEzI-sjA2zvaYlUNVO2xJM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300067
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QCOM_RPMH depends on QCOM_COMMAND_DB, so the RPMh RSC device and the
children it binds, such as the clock and power domain devices, are only
built when Command DB is enabled. rpmh-rsc.c itself never calls into
Command DB, only the RPMh users do.

In some scenarios, such as Snagboot mode, no Command DB data is
available, so there is nothing for the driver to read. The RPMh RSC
device and its clock children are still needed there, for example the
rpmhcc clock used by UFS.

Remove the dependency of QCOM_RPMH on QCOM_COMMAND_DB, and add stubs
for cmd_db_read_slave_id() and cmd_db_read_aux_data() so that the RPMh
users still build when QCOM_COMMAND_DB is disabled.

The stubs return CMD_DB_HW_INVALID and an error pointer, and
cmd_db_read_addr() already returns 0. The power domain, regulator and
interconnect users therefore fail to probe with an error message,
which is what they already do when Command DB has no data.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v10:
- Newly added in v10, replaces the cmd-db.c change in v9
---
 drivers/soc/qcom/Kconfig  | 1 -
 include/soc/qcom/cmd-db.h | 7 +++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/Kconfig b/drivers/soc/qcom/Kconfig
index cdd9e30f43e..1799925f07a 100644
--- a/drivers/soc/qcom/Kconfig
+++ b/drivers/soc/qcom/Kconfig
@@ -20,7 +20,6 @@ config QCOM_COMMAND_DB
 
 config QCOM_RPMH
 	bool "Qualcomm RPMh support"
-	depends on QCOM_COMMAND_DB
 	help
 	  Say y here to support the Qualcomm RPMh (resource peripheral manager)
 	  if you need to control regulators on Qualcomm platforms, say y here.
diff --git a/include/soc/qcom/cmd-db.h b/include/soc/qcom/cmd-db.h
index 16609ac9d78..0d5693decd1 100644
--- a/include/soc/qcom/cmd-db.h
+++ b/include/soc/qcom/cmd-db.h
@@ -28,5 +28,12 @@ const void *cmd_db_read_aux_data(const char *resource_id, size_t *len);
 static inline u32 cmd_db_read_addr(const char *resource_id)
 { return 0; }
 
+static inline enum cmd_db_hw_type cmd_db_read_slave_id(const char *resource_id)
+{ return CMD_DB_HW_INVALID; }
+
+static inline const void *cmd_db_read_aux_data(const char *resource_id,
+					       size_t *len)
+{ return ERR_PTR(-ENODEV); }
+
 #endif /* CONFIG_QCOM_COMMAND_DB */
 #endif /* __QCOM_COMMAND_DB_H__ */

-- 
2.34.1

