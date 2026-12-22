Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF8A606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 07:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=c03TB3V2;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FnfuSRQ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YGcRldAW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B0526809EB;
	Tue, 22 Dec 2026 07:26:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OVv_6JhWgwFl; Tue, 22 Dec 2026 07:26:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D5982809F6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797924362;
	b=IIQw/56axQ+w6pVT2GZVSLK7/r68JuADTlsezFIJ7GiCn/udoiyClc4xX3gwu/slOGlG
	 PzZxYCkxpKfbn/XNMlY4k9691/9LB4Xio1sV621grCZ/5xHeOR8B/X5SxNpjLxhypiIpW
	 S8Xi2r3vLuTn98HHAWsKBBwXBRXiKEmqy9LtnzTIUc1+36tsWTA3SJrfxoFwMgUiJVLze
	 OilHOnzp/+MvU5sgWlH+SfEKsisUGzkTJY35sr85Cg9skEzALwv6WtahoU1lEBUJDiwiH
	 YkkBH+awiakHzJrrK8QxdR7EgHzwSLcp3GpdnbIzTtcieHsmeK2/GcJa2MJYBF6bX3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797924362;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=tnOM2+/gPvmFdEpPer9yVPnDViZldqoZhWYdA/Tc3vg=;
	b=hIoAlhj8qasjT5tCn4Y2YU9CUEeiKjZnlXzWgEi8q3cg03rzGQQKcQQQ140lJ4yKEBKW
	 +h3e8+JSPwpcLMX5hReY4TTqSLI8jnYLgNjmeojEwdaHBpPwGLSCU/QeuO53vCCYx5C2I
	 0vCRU2Q3tJoRaFfiRwqYXLkT40RcNJyFxr1LFmDuLIDJuQOBaAyoFAQpWNX5Ier3ueItu
	 zjyH2RQp7+WkFphrGC7D2jAa9zPafSB9yuzVpTyeGthxK/lN6Ggc2p9EXFyu5WFpSyL9n
	 azU2d9lTu+BCwJeiWxlF0vjMuHzLW+vCCfUXWoS4oxRnsi2oVH62PZ6RCX4gtPFRi6g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797924362;
	bh=tnOM2+/gPvmFdEpPer9yVPnDViZldqoZhWYdA/Tc3vg=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=c03TB3V2lcJIa98TzD9c6RUMTCPZ8vHJo9EhjpJQ2GTV0k+69BNu8dDkiO25QxHme
	 xqmFQBUh+oT6wkbEDMvyU7UbQyoJIRBLpQF+zcRGM6pqVxSFIDpDpS0BNHeacghW4P
	 LDkHXhKHZF3fJ9ntXRyDMjp3U0hfoO1o2On/stxSRgjNbDI2/PLmUQyMwMgOCjM59p
	 UfoZMW8FheWBdLJRcmkPzK61OGLn+NP1pUklxu6wEchJIES5OfmCl5Maio/wiC55uU
	 nuS2Lak0BCuzQAicGtl82P96aZxvurkpQsU56wQn5ij2qSXFpUYTnGmtBKD02gpxoV
	 ETEGRfcbpgLWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D5982809F6;
	Tue, 22 Dec 2026 07:26:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B35E3DB
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1CDB0401C7
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:26:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GJ7VrpTKjbMf for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 07:25:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B02D240111
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=FnfuSRQ1; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=YGcRldAW
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B02D240111
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:25:57 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM5V7I32818401
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:25:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=tnOM2+/gPvmFdEpPer9yVPnDViZldqoZhWY
 dA/Tc3vg=; b=FnfuSRQ1z+AjaOV+bGw+zyGitVPY7FwKQ7dOFVe8ekkVAw0V/08
 O7Ans46AKcwbIbLNOs6xFrOI6V1FA1Az+HkwDityownPiaamwFB+PyevB0cC/67O
 Cb7zJKDYMqEjG1UnIkJQexerYCDsg7JomB+puKD4dKHzZZUaGdd3MjWTw+reyDx4
 8WNkqn62WuKYoUGs0E6NJAZZJ/e8XjWWoG5cUxoUfjf0yMEL+Lr4/PVHQRwoMPI6
 lAhDAsv8r0SAbGs4kSmryj0Kyulviuabxe8US391YOr3VtiwlsqpSQaMk/lIpxjV
 Hbip52IUzohNQLw59tLvPIBd1UfwvJGdLzg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gebt4q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:25:56 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38abcd4209eso866246eec.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 23:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797924356; x=1798529156;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tnOM2+/gPvmFdEpPer9yVPnDViZldqoZhWYdA/Tc3vg=;
 b=YGcRldAWjDOLWlsrr8p4Ub2PiKV0bomPQBNgyW1v6ipNgAEYA+l/mxPjbQSn15Bxfz
 nRmKjVcF9QRPPSajm0Jw8MR7t3NZtSwThxTQhrb5aJdb3frrpslmeNrSzZdjM65ieGJs
 lXKQn/YQMNe9PhsXDWIRIQvUHvVCbmUGcZYC9wp5x/LdBdHimlD49zqWHRW52IVSBrpq
 4nvunGOiDb23ZK16AcBYLZqxt0veva3ni0QAHOmmpAHzk8/EBkmf9/eSszqilY+Jv3rB
 Wc8YRwZjbYiqeq9BU4yB6Id0SMPi6YfsRqjHKfUodD7UMSe8j0drkCr2mVbrK/YVuOJ9
 nLfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797924356; x=1798529156;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tnOM2+/gPvmFdEpPer9yVPnDViZldqoZhWYdA/Tc3vg=;
 b=mcwIAHX0sBNGHdpmbdbJCCbaNoasA/XgWDTK50+IGBg8xRuR6Rf9nDtg1qdXbZxXGq
 jTKuIsqvIxFhfJfbYj/kd1rM+ucx2mIHpKKHtckabOb28EJsrVXPlJmnczPFXelA5W2i
 QkmMiWIzdLsJbUU6lst/NJ78teZH3sSDlRvRJ/OF7soNB63vvElObeHHXsZnYUkHaR+t
 B4dAO5JFY2OHF+Ul5VKTQNvhrqIGW7SqLl0nDzFj7UsURtJW+LHJY84EI9GZUPBqs5vS
 pP1kU8hdUGCkzrOyCcZ2SN2sF2SkLexsyaw6RlAHbXm2Z5v/TACxdRi1i9z6YHQ2+ONz
 dCjw==
X-Forwarded-Encrypted: i=1;
 AL+hErEDpMjWMLtjVsqEVVbfP4PLOtZ0qlX7n22SgWyPNiw++DD/D14m4lDV2jTpkbbcijfWs5HTzZs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHHoqFc1bvygLfYKzAyUiPON78qGbO9i1kKFdIkpplWMpcU21h3
 CBJfr15LGOzDr86eLSUQugJ+x0QvLJqCY2mAO2m0PVX0edNd3K+ZAOmZU12m34Jizd+4JENVTgd
 hneIHfujg56c565V1uRO7aQlZ9XsGsQpQCY11y538bBXEUMpjhoq8GJU5nTjgFa5bK6wc+z8=
X-Gm-Gg: AZFdTZdGYxMXQDnfUnH7quPuOm1tl0XMWFajYa7/nILOba+ivzRaKUSOb1svL98aw7Z
 VIxBR+yCkldn4oOgdwh3uptUgMovUB4HsFXUKNE5zvYk1m7iv+MAoNXS4vXSt1tBAILrJmtU8VF
 uhWSq+MnouoQspXf/RsHY0ILxHcAxWsu4I0tXk92V9EsoK3YIb1YBllJM4NJB804O4OI23azdc1
 HxHqZorNjDY0WFGDM48IskLa4+csJM4rU+N1OjNVdjxMDEFMZU5OSu5qxcaj2mxZroqxNjJILPC
 cpG0IBXg2TpXuehspg1uFOc0vhSX/wUgDLlfcSvQYITotrQaweWPoPIiFnyf3G4Ib80WJEnD/xS
 ATiUPzytWnzUCo4MedtPJY/zsHezIAesZggq2JBhGre8KkycjlAxYv2rSGe99iEfqCgqQ2xulOF
 yfvH8H1U3Bc97VeM9IUjQq7+c658dAAFG2bR7eX6c24byiDCY1Vr0/PhAMOD6m9Yb5Z6h1EwiUd
 emzUNs=
X-Received: by 2002:a05:701b:451a:20b0:1bb:163b:d71a with SMTP id
 a92af1059eb24-1c9b76f9574mr1003887c88.6.1797924355502; 
 Mon, 21 Dec 2026 23:25:55 -0800 (PST)
X-Received: by 2002:a05:701b:451a:20b0:1bb:163b:d71a with SMTP id
 a92af1059eb24-1c9b76f9574mr1003870c88.6.1797924354962; 
 Mon, 21 Dec 2026 23:25:54 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c1601896besm29595925c88.12.2026.12.21.23.25.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 23:25:54 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com, xypron.glpk@gmx.de,
 ilias.apalodimas@linaro.org, balaji.selvanathan@oss.qualcomm.com,
 david@ixit.cz, Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 hehongbo918@gmail.com, kforce@gmail.com, tomaspaukrt@email.cz,
 jbx6244@gmail.com, aswin.murugan@oss.qualcomm.com,
 naveen.osdev@gmail.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v2 0/3] serial: msm_geni: Suppress UART TX/RX when debug cable
 is disconnected
Date: Tue, 22 Dec 2026 12:55:40 +0530
Message-Id: <20261222072543.180047-1-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: txkmFLpQ5ZZW4f2TxCgykihmX55sl_7P
X-Proofpoint-GUID: txkmFLpQ5ZZW4f2TxCgykihmX55sl_7P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX7rDqs9G8x4TD
 xmQ8sIJtj+4rmG+HJVXKk82h8Cy8B9xj3YMAvpFBvAlChm9FwfKbO9lC/E5Eu5779lGockVVD6V
 fDSAPhm+I4btGKeZHGFTAjgxqmMGdO6Vih4WzbGPsf+3J3wJ/BfDi3f3Ot0vU/u5tVRv9+nuLUu
 hkLKyF0BpVdbeyvd0lw+d0n1pUOdOJyEboFINwTdYxF27XgbIcj1nBEwhphYbC9WrRKNlgdLsKX
 hSyWL0hvUnVb7IleLatWt1jP1oxbgdT4vEZhBDFUry8zSQLe7ugqur8QfPA8+6+0V0GXHfcKZj/
 JUM3H9BmWFKwR7jnRX/5yeESTHduM0indfNs39j7kv1xKRU6KpXNwBWs+/gwq9Ch0VTf8s4Pqhg
 qKFwbujBdJM+ltunEBxZs/dW03vcJ9ZfkoDO0AI6ugJeFFo2rUuR9ngeLVDclo6pKJ3CMtEOqAR
 syB1J/kYZlog6fB8WDA==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a2604 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=WAH8n8ee60Z6bdSP2PgA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX+qC+87pN5wc2
 wrqvAXTECWPSn9S860+IE5Vx+jvjadUaiXlT/J0LKZ7tksWdL2oIbXI/Q9pieQU4qFkeyr7mU4d
 Qkr1BtlQtuOaPU+U7uV7+7FLFsGLraM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds debug UART cable detection support for Qualcomm
platforms to avoid unnecessary serial operations when no debug
cable is connected, improving boot-time KPI.

The series also adds an optional is_connected() operation to the
serial uclass, allowing drivers to report their connection state.
The EFI loader uses this to skip the ANSI console-size query when
the debug cable is disconnected, avoiding a potential 100 ms
timeout during boot.

Normal UART console operation is preserved when the debug cable
is connected, regardless of the configured log level.

Changes in v2:
- Improved UART cable detection by polling RX BREAK status for up to 2 ms
  and suppressing RX operations when the debug cable is disconnected to
  avoid unnecessary polling.

- Added an optional is_connected() operation to the serial uclass and
  implemented it in the MSM GENI driver to skip the EFI console-size
  query when the debug cable is disconnected.

Link to v1: https://lore.kernel.org/u-boot/20260827073436.4113558-1-aswin.murugan@oss.qualcomm.com/#t

Aswin Murugan (3):
  serial: msm_geni: Skip UART TX and RX when cable is disconnected
  configs: qcom: enable CONFIG_MSM_GENI_SERIAL_CABLE_DETECT
  efi_loader: Skip serial console-size query when disconnected

 configs/qcom_defconfig           |  1 +
 drivers/serial/Kconfig           |  9 ++++
 drivers/serial/serial-uclass.c   | 10 +++++
 drivers/serial/serial_msm_geni.c | 74 +++++++++++++++++++++++++++++++-
 include/serial.h                 | 24 +++++++++++
 lib/efi_loader/efi_console.c     | 17 +++++++-
 6 files changed, 133 insertions(+), 2 deletions(-)

-- 
2.34.1

