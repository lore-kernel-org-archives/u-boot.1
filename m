Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304B6606A321
	for <u-boot@archiver.kernel.org>; Sat, 28 Nov 2026 22:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PEQk5Lep;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IBzR++z+;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U/VJrfeY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ED85B4053A;
	Sat, 28 Nov 2026 22:05:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3L1x4RB8dB7R; Sat, 28 Nov 2026 22:05:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AEBE84053C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795903546;
	b=ndv7ssBlKYTAyW8sM4b+wJtQ6Q7Z3ZhieJ+RpW1jhDJQNw1HhGTql9TNCagjY98rTmpV
	 gr+BOpmgwRj9RDWjwAUZANwRxCJQ/dbvzHZ45eiSCqO89M5Za9mtzVMhVGKYUy/AOU2Wc
	 2R5A5VaDZczmtoAtOYO7CM5RhhdbffpBIICQVUSrNV+MssNAiIWsjYXNOmfiJsTLQBgH1
	 AQXdyKpEXBQv1OIJ6+8uGs/5AkoK2V4H2t3txpR5l6mPcCaTG6w2G6DoGRamUvWvZQ8gs
	 QXpfMcnqLSjuZuU60c116mpfLMGBB8tXsfDlt5poIlUeRoZbvx2kah5jNGf0JUZhjrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795903546;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xx9Dhk1z0zTpEEb8DdPSFm9FOjW6XqOv1dLE9y0oez8=;
	b=kZMMLJGeqe8ot/Cht3t+qCAo5PQMheB8nh4uIRU5JwK8WwUWfYz32kSxYSGevePrg24I
	 oZi/sO7MeCnpMNIaYRovzp/XLxu6l3nZ/ir+Sjx55l2EWfUmVtVxnI+0qoEHW/hJ4/fOS
	 eMq+vgmMffxxg2erOkWa3kWtJku5inU4kF+QBL19dLF43MVD7WLp7L1AdiQ3cU0AXzfwW
	 pbBgdhBScmng0PxzRjLgkANOS9FWdFWzwMmCDuTaUMHIzdQDINwEbgYgDX9dQ9ObbjkxY
	 gTH8W91magXSxb7iA2UI7NrYs9Ue3GumBHgbkHdPsiLvx+4QBQ3543ZrmSN+c3Vs+jw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795903546;
	bh=xx9Dhk1z0zTpEEb8DdPSFm9FOjW6XqOv1dLE9y0oez8=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PEQk5Lep4vVzPxQO1jYpQlM70JVdFmDi3Xis1RnLeCy8qX4ZCMH5VgTbPv+3/MwwN
	 xOl1U+v3UX3/isvjY8vEL84uaUgItTP22Lf1gQCDI1/nKa+5oZ+M5/2/Ud9MqedCtu
	 t8VNdge1KKlu2NPBZUNmcxHYyyW5l4MqZRCQjhlXSsLXROBvcqOa3c5qQGVrEpynlA
	 PjaRWRujFEQkTASgbI4HdG69VT0Lhheyk4gwGVyEKAmnLRtn08Hq/PtyO1H1rqaz6z
	 i0+XjToYXdg7ahX9ENtJSlwBX8k4evXkWPj40HgLER93r/Lr8uHTZM391GqJ4euhrK
	 FFUK5NLLbPhTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AEBE84053C;
	Sat, 28 Nov 2026 22:05:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B76B626D
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:05:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B416440081
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:05:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RHK6wRJHGPyX for <u-boot@lists.u-boot-project.org>;
 Sat, 28 Nov 2026 22:05:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 21BF34005D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=igor.opaniuk@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=IBzR++z+; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=U/VJrfeY
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 21BF34005D
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:05:41 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ASLU1S22139652
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:05:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=xx9Dhk1z0zTpEEb8DdPSFm
 9FOjW6XqOv1dLE9y0oez8=; b=IBzR++z+aX+VjHqxvYtbu73JEwTIlov8zSVl06
 r+JYg2yyVrIrBHXDwv8qRBKSW+PoId4VAVM2t6cw3HyI3gghi1xrqI8C9CrbwINz
 AHIh4mN2fp+5PVskm9MuJ/dztiixtSzsqmZgYV2T7wgqbB+/qkJrKPmBSW57yG8s
 UjdCJz6axzjCh8BIiJiJa5mars62cbjKgfFg3WnVCWwzvkcdFOqGgiRXOXxvdv0H
 iiP6P/UgmAInGXx0exCgvGxMGF9mqS7wUXKguqHRXTg9klxWhpoMJ8PofBbks8MM
 5hTlvVWLea4js2v0eq6lCsK+6Q5Wrj6gZeG1JnpYsbcA1H/A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u1rp1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:05:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94967c6d4f4so1036536785a.2
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 14:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1795903539; x=1796508339;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xx9Dhk1z0zTpEEb8DdPSFm9FOjW6XqOv1dLE9y0oez8=;
 b=U/VJrfeYIttzpoAR6ZoraSCHL0lnEAMedV04pcjUyT2xobx1sAAehWuMhm1p5KkRe8
 wy6+Tojq5j6Z/obfJljoTgIxDvhLSzpPZ/rIfHUq6GGQHbMPXt0E0CIpN79+OiFVsLZO
 Q3vTOKm13qHC32+nus7HqtT4aKEzFUvenRBoS7hxDcoaFBFkDJwrDjwcpoaaKhkdTG2X
 2NA0UBVua4WckEcM2kNE7Y6YlUIMpVEBPbV6JFoQjCNEN0YviTca1YS2GLncUeFUgdR3
 T3c02JV83FkKs72czZizRlyVngFxkKrF3/h45cwNLcalJdtirrO5OtXnhR3tyhYdLx3P
 GZIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795903539; x=1796508339;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=xx9Dhk1z0zTpEEb8DdPSFm9FOjW6XqOv1dLE9y0oez8=;
 b=IpO+ZxZg6Bbm7N76MbViT7SNZ0C0/AF9hFcer51jnYoRrjyyIfSk5gtDeRWigahHYa
 9pqVGRyn6DlWVrx05avzF3L0o+Ak9+uIl8ojN/24ZuWf/DjcfWcgYNCQjaf+lWfCMXZU
 EB6JaX/LvAEeu8TIz13OJEH58z2DE+fJ49NpSWjWOSKKHo1S1U3YCVvAwWmDu4Tpog3f
 H5KCvN4XyVsSK6KTH0FaPZrhSMEueldQDmBFXmNoZAXWMfrh017y2RhZhO3hY4De1JRF
 xUl+NUNDOB64kPAOtsKX1EC9NnEoxHQmoChUpemZPAhHkS4LdjA/Ny6/UHMUNSGvvyAD
 jGiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF+8hGwKcEhjXbV+/7N6z6o8cC0dw5rqXpWvujMlfAMv20ATYySE7X7K0ApL2Bw4IqAY2kRQBw=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+vQYPiL24WxEiWcvxtQQUuLtiMuHK9fXMefTgdqEhqOepYSzid
 hBirxATSu/Ww7aDbCSviUaCwBOLtYMOcBYT58dyC9fzi3PC/8PwJHmua8ubpp4xcWTtHcEpqq/a
 jjqe00QToqOntKEamweSZ4/IwrgAGCIiBdUwtzrOXPAQPz4dy4dwKa4zYVt5UJVNLzVtt6WOT5W
 594oY=
X-Gm-Gg: AZFdTZcfN7cLX9ipPsZLW+RwyttYfgAbhcUnD5GeVy8LXYO2YH1/bSmaFviXZk+zXo2
 nsv8ZDACajnNH2FLz3MexGZCTfog96FD7mFWrFDYw6vtz66TzwzwzPqa60zJMMrpwYMSVL0UqZ+
 JXjTcDFNlXg2u5vk2ipBXGILOulCHR9ewURhZ2PgZ8BvbvN6O4bjXt104uBkeiWmXqi9q7SxVDU
 6q5tHDeBwN2XQwBAYifZqqgsDK+BaLm74sINwnOWyie81gZ8eBpUsA86YwGMLYuyQdDbeD3W1ck
 fF52TabiPUT0OitO/vbUn1VQUZizHIrOVXXtbn7/y7gSAG0/NcoqYImjcH0LEEzIuI9+QkbMnxI
 y/isyDaJO7z6KDdA003LUQ8IarS9Yh0cMh5n8Q6VNCxopo+rs2Uqpwty0YHwTFTNgjS04rx8w2k
 E8NBOvAcXif9z3
X-Received: by 2002:a05:620a:2886:b0:949:44d2:3275 with SMTP id
 af79cd13be357-949ba9b9893mr5848613185a.21.1795903538985; 
 Sat, 28 Nov 2026 14:05:38 -0800 (PST)
X-Received: by 2002:a05:620a:2886:b0:949:44d2:3275 with SMTP id
 af79cd13be357-949ba9b9893mr5848607585a.21.1795903538342; 
 Sat, 28 Nov 2026 14:05:38 -0800 (PST)
Received: from [127.0.1.1] (93-159-22-70.cgnat.inetia.pl. [93.159.22.70])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513ad01afbsm1005810666b.5.2026.11.28.14.05.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 14:05:37 -0800 (PST)
From: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Date: Sat, 28 Nov 2026 23:05:36 +0100
Subject: [PATCH] optee: load Trusted Applications on request from OP-TEE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-upstream-optee_load_ta_b4-v1-1-92e242018966@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2N7wrCIBxFX2X8PidMJwN7lQhxeiujpvlnBGPvn
 tU+Hjj33JUykkemY7dSwuKzD3MDfujI3sx8BfOuMYlejLznktWYS4J5shALoB/BOF2MniQTUOM
 gB6WcsdT2MeHi37/26fznXKc7bPkGdyPhVdtp2bVt+wC0yJoFkgAAAA==
X-Change-ID: 20261014-upstream-optee_load_ta_b4-2e9634399dac
To: Jens Wiklander <jenswi@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Tom Rini <trini@konsulko.com>, Jan Kiszka <jan.kiszka@siemens.com>,
 u-boot@lists.u-boot-project.org,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI4MDA4OCBTYWx0ZWRfX82fC3/s4n1uO
 kFMhqvHiDNeV66AIrXDvQhM7NFSgmBBfP5aq/B0ws6EC1xNxoJVV/CEqdSv2Q/E5ML2pQawRjfF
 1J1A4xMUg/GG51WIo4vLfmfirrCM4kxxtf5pgfhzKZXr7HdZOP9oZHrhZaxdvnGloznofvbe2X0
 ioyULmoF1TSnq6myXYimH54vJA38x4f5woLoJu7gEncPevuYn22qfgdbHztRZXmCYpPEIWW2DSO
 chEid03W+eycBA7dqkqXyyDiZzBZ95IIxM25TOFXk6SG5qFjV60mSDyaBZoZRh7eKzW5756DJYT
 Guo5F9e6UFj8dCCxYKGOOPbpG8qB63R+01Atat6XS6KgHSzT8FaRySjneaIbqVGbU7PQn9+MleR
 AKdvcbglvzDowKtYfkocQ9MMqe++V6qWCOeb+Z4+4DA4PiPiDtR1xf/ygXjRPFiKXWzfP8RW/MV
 zzW2by1xtFhv8Mpn6Gg==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0b5034 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ySe+0nHqNG5yihRO1pIWsw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=5p_tG3gqAAAA:8 a=EUspDBNiAAAA:8 a=so3FeS-DgdMGKpKsFt8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI4MDA4OCBTYWx0ZWRfX9S3qpCKq8kyq
 Ro1nBujL/Oh5XdXh9Jmfs5tSSBlFtBGeqbjvSo65p6KrOY4y4BA1yOcK488Q2qaQdnZXvNCUCqg
 ecTDTpCmctIXscFAlm8AkeNSFULmK80=
X-Proofpoint-GUID: 7JY278giyDdCYQfI5RhL8HZ00vReH-_Y
X-Proofpoint-ORIG-GUID: 7JY278giyDdCYQfI5RhL8HZ00vReH-_Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-28_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611280088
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

U-Boot can only open sessions to TAs built into the OP-TEE image as
early TAs, because nothing serves OP-TEE's OPTEE_MSG_RPC_CMD_LOAD_TA
request.

Serve it in the OP-TEE driver. Two sources are tried in order:

  - OPTEE_LOAD_TA_FIT: a FIT image in memory, with its address and
    optionally its size in the "optee_ta_fit" environment variable
    ("<addr>[:<size>]"). Each TA is a sub-image named by its UUID. Its
    hashes are checked, and so are the image signatures that U-Boot's
    control device tree requires.
  - OPTEE_LOAD_TA_FS: "<uuid>.ta" files in a directory on a block
    device, the layout tee-supplicant uses.

U-Boot only hands over the bytes; OP-TEE verifies the TA signature.
OP-TEE has to keep its TA version database in RPMB
(CFG_TA_VERSION_DB_RPMB=y), see doc/README.tee.

Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
---
U-Boot can only open sessions to TAs that are built into the OP-TEE
image as early TAs, because nothing in U-Boot serves OP-TEE's
OPTEE_MSG_RPC_CMD_LOAD_TA request. For the AVB TA this couples the two
firmware images: the TA has to match the AVB code in U-Boot (persistent
values, lock state handling, rollback index layout), so each U-Boot
update that touches AVB also forces an OP-TEE rebuild and update, even
though OP-TEE itself did not change. The same applies to any other TA
U-Boot uses at boot (SCP03, fTPM, provisioning TAs).

This patch lets the OP-TEE driver provide the TA binary itself, the part
of tee-supplicant that locates TA binaries. Two sources are tried in
order:

  - OPTEE_LOAD_TA_FIT: a FIT image already in memory. The
    "optee_ta_fit" environment variable holds its address and
    optionally the number of bytes loaded ("<addr>[:<size>]"); with the
    size, the FIT and the TA in it are checked to lie within those
    bytes. Each TA is a sub-image whose node name is the TA UUID. Its
    hashes are checked and, with FIT_SIGNATURE, the image signatures
    that U-Boot's control device tree requires (required = "image").
    Signed configurations are not used, since the TA is looked up as an
    image. A board can ship the TAs together with U-Boot, signed with
    the same keys, and update both as one unit.
  - OPTEE_LOAD_TA_FS: "<uuid>.ta" files in a directory on a block
    device, the layout tee-supplicant uses. Interface, device and
    directory are configurable at build and run time.

Request handling: OP-TEE asks twice, first for the size and then with a
shared memory buffer to copy the binary into. The size query arrives as
a memory reference without a buffer (a TMEM parameter with a NULL
pointer, the way Linux's tee-supplicant sees it), the data request with
the shared memory this driver registered for OP-TEE. A source that can't
be opened (no FIT image at the address, no filesystem on the device) is
reported and the next source is tried. A TA that fails the FIT
verification, lies outside the loaded FIT, or is an empty file stops
the search.

Trust: U-Boot only hands over the bytes. OP-TEE verifies the TA
signature against its trusted key and keeps the anti-rollback version
database in secure storage, so the source does not have to be trusted.

Limitation: secure storage on the normal world filesystem is still not
provided. TAs that need persistent storage while U-Boot runs must use
RPMB, and OP-TEE has to keep its TA version database there too,
otherwise opening the session fails with
TEE_ERROR_STORAGE_NOT_AVAILABLE.

Dependencies:
- run time: the first session to a TA loaded this way makes OP-TEE touch
  its RPMB storage (TA version database, CFG_TA_VERSION_DB_RPMB=y). When
  that is the first eMMC access, U-Boot needs commit 35c7097a69f ("optee:
  do not announce RPMB from within a supplicant RPC"), which is in next,
  or it deadlocks.
- OP-TEE: built with CFG_TA_VERSION_DB_RPMB=y, see doc/README.tee.

Tested on QEMU virt on top of next (42680af8d15) with OP-TEE master and
the optee_examples hello_world TA (not an early TA):
- loading from a FAT image on virtio and from a FIT image, with and
  without the size, with embedded and with external data; size query
  and data request; repeated sessions
- refused by U-Boot: a FIT with a corrupted hash, a size that cuts off
  the FIT or the TA, an empty TA file
- an invalid FIT address falls through to the filesystem; a missing TA
  gives TEE_ERROR_ITEM_NOT_FOUND
- the AVB TA on eMMC RPMB afterwards
- builds with only the FIT source and with only the filesystem source

A tampered TA (rejected by OP-TEE with TEE_ERROR_SECURITY), FIT taking
precedence over the filesystem, a required FIT image signature and
booting Linux afterwards were not tested on this base; the first, second
and last were tested on an earlier one with OP-TEE 4.11.0-rc1. "cmd:
optee: report TEE errors of the hello world TA", sent separately, makes
"optee hello" report a failed load instead of printing the unchanged
value.

Azure CI run:
https://dev.azure.com/igoropaniuk/u-boot/_build/results?buildId=63&view=results
---
 doc/README.tee                    |  59 +++++++++
 drivers/tee/optee/Kconfig         |  63 +++++++++
 drivers/tee/optee/Makefile        |   1 +
 drivers/tee/optee/load_ta.c       | 267 ++++++++++++++++++++++++++++++++++++++
 drivers/tee/optee/optee_private.h |  19 +++
 drivers/tee/optee/supplicant.c    |   3 +
 6 files changed, 412 insertions(+)

diff --git a/doc/README.tee b/doc/README.tee
index 79e7996a6f5..e101916370c 100644
--- a/doc/README.tee
+++ b/doc/README.tee
@@ -97,6 +97,65 @@ RPC (Remote Procedure Call) are requests from secure world to the driver.
 An RPC is identified by a special range of SMCCC return values from
 OPTEE_SMC_CALL_WITH_ARG.
 
+Loading Trusted Applications
+============================
+
+A session can only be opened to a Trusted Application (TA) that OP-TEE can
+find. TAs built into the OP-TEE image (early TAs) and pseudo TAs are always
+available. Any other TA has to be supplied by the normal world: OP-TEE sends
+the OPTEE_MSG_RPC_CMD_LOAD_TA request, first to learn the size of the TA
+binary and then again with a shared memory buffer to copy it into. In Linux
+this request is served by tee-supplicant from /lib/optee_armtz.
+
+With CONFIG_OPTEE_LOAD_TA the OP-TEE driver serves this request itself, so a
+TA can be updated without rebuilding OP-TEE. U-Boot only provides the bytes
+of the TA binary. OP-TEE verifies the signature of the binary against its
+trusted key before loading it, and version checks for anti-rollback are kept
+in secure storage, so the storage the TA is read from does not have to be
+trusted. Two sources are available and tried in this order:
+
+- CONFIG_OPTEE_LOAD_TA_FIT looks in a FIT image already present in memory.
+  The "optee_ta_fit" environment variable holds its address, optionally
+  followed by a colon and the number of bytes loaded there, both in
+  hexadecimal. With the size, the FIT image and the TA in it are checked to
+  lie within the loaded bytes, so it should be given whenever it is known.
+  Each TA is a sub-image under /images whose node name is the UUID of the
+  TA, for example "8aaaf200-2450-11e4-abe2-0002a5d5c51b". A boot script can
+  load such a FIT image from any storage before the TA is needed::
+
+      load mmc 0:1 ${loadaddr} tas.itb
+      setenv optee_ta_fit ${loadaddr}:${filesize}
+
+  The hashes of the sub-image are checked before the TA is handed to OP-TEE.
+  With CONFIG_FIT_SIGNATURE the image signatures that U-Boot's control
+  device tree requires (required = "image") are checked too; a signature
+  made with a key that is not required does not stop the TA from being used,
+  and signed configurations are not looked at, because the TA is looked up
+  as an image. OP-TEE verifies the TA binary on its own in any case.
+
+- CONFIG_OPTEE_LOAD_TA_FS looks for "<uuid>.ta" files in a directory on a
+  block device, the layout tee-supplicant uses. The defaults come from
+  CONFIG_OPTEE_LOAD_TA_FS_IFACE, CONFIG_OPTEE_LOAD_TA_FS_DEV_PART and
+  CONFIG_OPTEE_LOAD_TA_FS_DIR and can be overridden with the environment
+  variables "optee_ta_fs_iface", "optee_ta_fs_dev_part" and
+  "optee_ta_fs_dir".
+
+OP-TEE unloads a TA when its last session is closed, unless the TA asks to
+be kept alive (TA_FLAG_INSTANCE_KEEP_ALIVE). Removing the TEE device before
+the OS starts releases the shared memory but does not close sessions, so the
+code that opened a session has to close it. After that the OS tee-supplicant
+provides its own copy of the TA.
+
+Secure storage on the normal world filesystem (OPTEE_MSG_RPC_CMD_FS) is not
+provided by U-Boot. A TA that needs persistent storage while U-Boot runs must
+use RPMB, which is served when CONFIG_SUPPORT_EMMC_RPMB or
+CONFIG_SUPPORT_UFS_RPMB is enabled. This also applies to OP-TEE itself: before
+it runs a TA loaded this way it records the TA version in its anti-rollback
+database, which by default lives in the normal world filesystem. OP-TEE has to
+be built with CFG_TA_VERSION_DB_RPMB=y (or without CFG_REE_FS) for that
+database to be kept in RPMB, otherwise opening the session fails with
+TEE_ERROR_STORAGE_NOT_AVAILABLE.
+
 References
 ==========
 
diff --git a/drivers/tee/optee/Kconfig b/drivers/tee/optee/Kconfig
index db0bcfa6f15..4b741d21ba2 100644
--- a/drivers/tee/optee/Kconfig
+++ b/drivers/tee/optee/Kconfig
@@ -38,6 +38,69 @@ config OPTEE_TA_SCP03
 	  Enables support for controlling (enabling, provisioning) the
 	  Secure Channel Protocol 03 operation in the OP-TEE SCP03 TA.
 
+config OPTEE_LOAD_TA
+	bool "Load Trusted Applications on request from OP-TEE"
+	select LIB_UUID
+	help
+	  Handle the OPTEE_MSG_RPC_CMD_LOAD_TA request from OP-TEE, which is
+	  issued when a session is opened to a Trusted Application (TA) that
+	  is not built into the OP-TEE image as an early TA. This is the part
+	  of the Linux tee-supplicant that locates TA binaries.
+
+	  U-Boot only supplies the TA binary. OP-TEE verifies its signature
+	  before loading it, so the storage the TA is read from does not need
+	  to be trusted. Secure storage on the normal world filesystem (REE
+	  FS) is not provided; TAs that need persistent storage must use RPMB,
+	  and OP-TEE must keep its TA version database there as well
+	  (CFG_TA_VERSION_DB_RPMB=y), see doc/README.tee.
+
+if OPTEE_LOAD_TA
+
+config OPTEE_LOAD_TA_FIT
+	bool "Look up TAs in a FIT image in memory"
+	depends on FIT
+	help
+	  Look for TAs in a FIT image already present in memory. The
+	  "optee_ta_fit" environment variable holds its address, optionally
+	  followed by a colon and the number of bytes loaded there. Each TA
+	  is a sub-image under /images whose node name is the UUID of the TA
+	  in standard textual form, for example
+	  "8aaaf200-2450-11e4-abe2-0002a5d5c51b". The hashes of the sub-image
+	  are checked before the TA is handed to OP-TEE and, with
+	  FIT_SIGNATURE, so are the image signatures that U-Boot's control
+	  device tree requires (required = "image").
+
+config OPTEE_LOAD_TA_FS
+	bool "Look up TAs in a filesystem"
+	default y
+	help
+	  Look for TAs as "<uuid>.ta" files in a directory on a block device,
+	  the same layout that the Linux tee-supplicant uses in
+	  /lib/optee_armtz. The device and directory default to the values
+	  of the OPTEE_LOAD_TA_FS_* options below and can be overridden at
+	  runtime with the "optee_ta_fs_iface", "optee_ta_fs_dev_part" and
+	  "optee_ta_fs_dir" environment variables.
+
+config OPTEE_LOAD_TA_FS_IFACE
+	string "Block device interface holding the TAs"
+	default "mmc"
+	help
+	  Interface name as used by the "load" command, for example "mmc",
+	  "usb" or "virtio".
+
+config OPTEE_LOAD_TA_FS_DEV_PART
+	string "Device and partition holding the TAs"
+	default "0:1"
+	help
+	  Device number and partition as used by the "load" command, for
+	  example "0:1".
+
+config OPTEE_LOAD_TA_FS_DIR
+	string "Directory holding the TAs"
+	default "/lib/optee_armtz"
+
+endif
+
 config OPTEE_SERVICE_DISCOVERY
 	bool "OP-TEE service discovery"
 	default y
diff --git a/drivers/tee/optee/Makefile b/drivers/tee/optee/Makefile
index f2af10999a9..0afb5be6a02 100644
--- a/drivers/tee/optee/Makefile
+++ b/drivers/tee/optee/Makefile
@@ -5,3 +5,4 @@ obj-y += supplicant.o
 obj-$(CONFIG_DM_I2C) += i2c.o
 obj-$(CONFIG_SUPPORT_EMMC_RPMB) += rpmb_emmc.o
 obj-$(CONFIG_SUPPORT_UFS_RPMB) += rpmb_ufs.o
+obj-$(CONFIG_OPTEE_LOAD_TA) += load_ta.o
diff --git a/drivers/tee/optee/load_ta.c b/drivers/tee/optee/load_ta.c
new file mode 100644
index 00000000000..b7489aade0e
--- /dev/null
+++ b/drivers/tee/optee/load_ta.c
@@ -0,0 +1,267 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * OP-TEE supplicant request: load a Trusted Application (TA)
+ *
+ * OP-TEE issues OPTEE_MSG_RPC_CMD_LOAD_TA when a session is opened to a TA
+ * which is not embedded in the OP-TEE image. The request is made twice: a
+ * first time without a buffer to learn the size of the TA binary, and a
+ * second time with a shared memory buffer large enough to hold it.
+ *
+ * U-Boot only provides the bytes of the TA binary. OP-TEE verifies the
+ * signature of the TA against its trusted key before loading it, so the
+ * storage the TA is read from does not have to be trusted.
+ */
+
+#include <env.h>
+#include <fs.h>
+#include <image.h>
+#include <log.h>
+#include <mapmem.h>
+#include <tee.h>
+#include <vsprintf.h>
+#include <u-boot/uuid.h>
+#include <linux/errno.h>
+#include <linux/string.h>
+#include <linux/types.h>
+
+#include "optee_msg.h"
+#include "optee_msg_supplicant.h"
+#include "optee_private.h"
+
+/**
+ * typedef ta_source_fn - look up a TA in one kind of storage
+ * @uuid_str:	UUID of the TA in standard textual form
+ * @buf:	destination buffer, NULL if OP-TEE only asks for the size
+ * @buf_size:	size of @buf in bytes
+ * @ta_size:	returns the size of the TA binary when the TA is found
+ *
+ * When the TA is found and @buf is large enough to hold it, the TA binary
+ * is copied to @buf.
+ *
+ * Return: 0 when the TA is found, -ENOENT when it is not and the next
+ * source should be tried, another negative error code to stop searching
+ */
+typedef int (*ta_source_fn)(const char *uuid_str, void *buf, size_t buf_size,
+			    size_t *ta_size);
+
+/*
+ * The FIT image is expected to be in memory already. The "optee_ta_fit"
+ * environment variable holds its address, optionally followed by a colon
+ * and the number of bytes loaded there, both in hexadecimal. Each TA is a
+ * sub-image whose node name is the UUID of the TA.
+ */
+static int load_ta_from_fit(const char *uuid_str, void *buf, size_t buf_size,
+			    size_t *ta_size)
+{
+	ulong fit_size = IMAGE_SIZE_INVAL;
+	const char *addr_str;
+	const void *data;
+	const void *fit;
+	char *end;
+	ulong addr;
+	size_t size;
+	int noffset;
+	int rc;
+
+	if (!IS_ENABLED(CONFIG_OPTEE_LOAD_TA_FIT))
+		return -ENOENT;
+
+	addr_str = env_get("optee_ta_fit");
+	if (!addr_str)
+		return -ENOENT;
+
+	addr = hextoul(addr_str, &end);
+	if (*end == ':')
+		fit_size = hextoul(end + 1, NULL);
+
+	fit = map_sysmem(addr, fit_size == IMAGE_SIZE_INVAL ? 0 : fit_size);
+	if (fit_check_format(fit, fit_size)) {
+		/* Report it, but let the other sources provide the TA */
+		log_err("optee: no valid FIT image at optee_ta_fit=%s\n",
+			addr_str);
+		rc = -ENOENT;
+		goto out;
+	}
+
+	noffset = fit_image_get_node(fit, uuid_str);
+	if (noffset < 0) {
+		rc = -ENOENT;
+		goto out;
+	}
+
+	rc = fit_image_get_data(fit, noffset, &data, &size);
+	if (rc)
+		goto out;
+
+	/* With a known size, the TA must lie within the bytes loaded */
+	if (fit_size != IMAGE_SIZE_INVAL &&
+	    (data < fit || size > fit_size ||
+	     (ulong)(data - fit) > fit_size - size)) {
+		log_err("optee: TA %s lies outside the FIT image\n", uuid_str);
+		rc = -EINVAL;
+		goto out;
+	}
+
+	if (!fit_image_verify(fit, noffset)) {
+		log_err("optee: TA %s failed FIT verification\n", uuid_str);
+		rc = -EPERM;
+		goto out;
+	}
+
+	*ta_size = size;
+	if (buf && buf_size >= size)
+		memcpy(buf, data, size);
+	rc = 0;
+
+out:
+	unmap_sysmem(fit);
+	return rc;
+}
+
+static const char *fs_setting(const char *env_name, const char *dflt)
+{
+	const char *val = env_get(env_name);
+
+	return val ? val : dflt;
+}
+
+/*
+ * TAs are "<uuid>.ta" files in a directory on a block device, the same
+ * layout the Linux tee-supplicant uses under /lib/optee_armtz.
+ */
+static int load_ta_from_fs(const char *uuid_str, void *buf, size_t buf_size,
+			   size_t *ta_size)
+{
+	const char *iface;
+	const char *dev_part;
+	const char *dir;
+	loff_t actread;
+	loff_t size;
+	char path[256];
+	int rc;
+
+	if (!IS_ENABLED(CONFIG_OPTEE_LOAD_TA_FS))
+		return -ENOENT;
+
+	iface = fs_setting("optee_ta_fs_iface", CONFIG_OPTEE_LOAD_TA_FS_IFACE);
+	dev_part = fs_setting("optee_ta_fs_dev_part",
+			      CONFIG_OPTEE_LOAD_TA_FS_DEV_PART);
+	dir = fs_setting("optee_ta_fs_dir", CONFIG_OPTEE_LOAD_TA_FS_DIR);
+
+	rc = snprintf(path, sizeof(path), "%s/%s.ta", dir, uuid_str);
+	if (rc < 0 || rc >= sizeof(path))
+		return -ENAMETOOLONG;
+
+	/*
+	 * A missing device or filesystem is the normal state of a board that
+	 * keeps its TAs elsewhere: treat it as "not found" so that the other
+	 * sources are tried. Each fs_*() call closes the filesystem again, so
+	 * it has to be selected before every call.
+	 */
+	if (fs_set_blk_dev(iface, dev_part, FS_TYPE_ANY)) {
+		log_debug("optee: no filesystem on %s %s\n", iface, dev_part);
+		return -ENOENT;
+	}
+	if (fs_size(path, &size))
+		return -ENOENT;
+
+	/* A length of zero would make fs_read() read the whole file */
+	if (size <= 0 || size != (loff_t)(size_t)size) {
+		log_err("optee: TA %s has an invalid size\n", path);
+		return -EINVAL;
+	}
+
+	*ta_size = size;
+	if (!buf || buf_size < size)
+		return 0;
+
+	if (fs_set_blk_dev(iface, dev_part, FS_TYPE_ANY))
+		return -ENODEV;
+	rc = fs_read(path, map_to_sysmem(buf), 0, size, &actread);
+	if (rc || actread != size) {
+		log_err("optee: failed to read TA %s from %s %s\n", path, iface,
+			dev_part);
+		return -EIO;
+	}
+
+	return 0;
+}
+
+/* Sources are tried in this order; the first one that finds the TA wins */
+static const ta_source_fn ta_sources[] = {
+	load_ta_from_fit,
+	load_ta_from_fs,
+};
+
+void optee_suppl_cmd_load_ta(struct optee_msg_arg *arg)
+{
+	struct optee_msg_param *param;
+	struct tee_shm *shm;
+	u8 octets[TEE_UUID_LEN];
+	char uuid_str[UUID_STR_LEN + 1];
+	void *buf = NULL;
+	size_t buf_size = 0;
+	size_t ta_size = 0;
+	int rc = -ENOENT;
+	unsigned int i;
+
+	if (arg->num_params != 2 ||
+	    arg->params[0].attr != OPTEE_MSG_ATTR_TYPE_VALUE_INPUT) {
+		arg->ret = TEE_ERROR_BAD_PARAMETERS;
+		return;
+	}
+
+	/* OP-TEE stores the 16 UUID octets across value.a and value.b */
+	memcpy(octets, &arg->params[0].u.value.a, sizeof(u64));
+	memcpy(octets + sizeof(u64), &arg->params[0].u.value.b, sizeof(u64));
+	uuid_bin_to_str(octets, uuid_str, UUID_STR_FORMAT_STD);
+
+	/*
+	 * The size query is a memory reference without a buffer, which OP-TEE
+	 * encodes as a temporary memory parameter with a NULL pointer. The
+	 * data request carries the shared memory this driver registered for
+	 * OP-TEE (OPTEE_MSG_RPC_CMD_SHM_ALLOC), a registered memory parameter.
+	 */
+	param = &arg->params[1];
+	if (param->attr == OPTEE_MSG_ATTR_TYPE_RMEM_OUTPUT) {
+		shm = (struct tee_shm *)(ulong)param->u.rmem.shm_ref;
+		if (!shm || param->u.rmem.offs > shm->size ||
+		    param->u.rmem.size > shm->size - param->u.rmem.offs) {
+			arg->ret = TEE_ERROR_BAD_PARAMETERS;
+			return;
+		}
+		buf = (u8 *)shm->addr + param->u.rmem.offs;
+		buf_size = param->u.rmem.size;
+	} else if (param->attr != OPTEE_MSG_ATTR_TYPE_TMEM_OUTPUT ||
+		   param->u.tmem.buf_ptr) {
+		arg->ret = TEE_ERROR_BAD_PARAMETERS;
+		return;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(ta_sources); i++) {
+		rc = ta_sources[i](uuid_str, buf, buf_size, &ta_size);
+		if (rc != -ENOENT)
+			break;
+	}
+
+	switch (rc) {
+	case 0:
+		/* rmem.size and tmem.size share the same location */
+		param->u.rmem.size = ta_size;
+		if (buf && ta_size > buf_size) {
+			arg->ret = TEE_ERROR_SHORT_BUFFER;
+		} else {
+			log_debug("optee: TA %s, %zu bytes%s\n", uuid_str,
+				  ta_size, buf ? " loaded" : "");
+			arg->ret = TEE_SUCCESS;
+		}
+		break;
+	case -ENOENT:
+		log_err("optee: TA %s not found\n", uuid_str);
+		arg->ret = TEE_ERROR_ITEM_NOT_FOUND;
+		break;
+	default:
+		arg->ret = TEE_ERROR_GENERIC;
+		break;
+	}
+}
diff --git a/drivers/tee/optee/optee_private.h b/drivers/tee/optee/optee_private.h
index 416fa66db4f..ec987980df9 100644
--- a/drivers/tee/optee/optee_private.h
+++ b/drivers/tee/optee/optee_private.h
@@ -148,6 +148,25 @@ static inline void optee_suppl_cmd_i2c_transfer(struct optee_msg_arg *arg)
 }
 #endif
 
+#ifdef CONFIG_OPTEE_LOAD_TA
+/**
+ * optee_suppl_cmd_load_ta() - provide the binary of a Trusted Application
+ * @arg:	OP-TEE message holding the UUID of the TA and, on the second
+ *		request, the shared memory to copy the TA binary into
+ *
+ * Looks up the TA in the enabled TA sources (FIT image, filesystem) and
+ * reports its size or copies it into the supplied buffer. OP-TEE verifies
+ * the signature of the binary before loading it.
+ */
+void optee_suppl_cmd_load_ta(struct optee_msg_arg *arg);
+#else
+static inline void optee_suppl_cmd_load_ta(struct optee_msg_arg *arg)
+{
+	debug("OPTEE_MSG_RPC_CMD_LOAD_TA not implemented\n");
+	arg->ret = TEE_ERROR_NOT_IMPLEMENTED;
+}
+#endif
+
 void *optee_alloc_and_init_page_list(void *buf, ulong len, u64 *phys_buf_ptr);
 
 #endif /* __OPTEE_PRIVATE_H */
diff --git a/drivers/tee/optee/supplicant.c b/drivers/tee/optee/supplicant.c
index 50b780037fb..71a594ed454 100644
--- a/drivers/tee/optee/supplicant.c
+++ b/drivers/tee/optee/supplicant.c
@@ -76,6 +76,9 @@ void optee_suppl_cmd(struct udevice *dev, struct tee_shm *shm_arg,
 	struct optee_msg_arg *arg = shm_arg->addr;
 
 	switch (arg->cmd) {
+	case OPTEE_MSG_RPC_CMD_LOAD_TA:
+		optee_suppl_cmd_load_ta(arg);
+		break;
 	case OPTEE_MSG_RPC_CMD_SHM_ALLOC:
 		cmd_shm_alloc(dev, arg, page_list);
 		break;

---
base-commit: 42680af8d15bb49201b298ab5f62058051c13083
change-id: 20261014-upstream-optee_load_ta_b4-2e9634399dac

Best regards,
-- 
Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>

