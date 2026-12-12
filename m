Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB58606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 02:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BmUJInUu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnF6wi2c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkycPbGF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5A1C18146D;
	Sat, 12 Dec 2026 02:58:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kHyz5e76-8Yb; Sat, 12 Dec 2026 02:58:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0F99F812F5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797044336;
	b=HAAilv1KwQdfw5aSiQIIb5y8HHDd3Zsk6lYq5rZ7vsZzhIpAnmMq/jPnmnnWLyNtQGXx
	 iDNK2IyfZbGnWC6qqJ6Af56zg2uGNVleQtKWzGE3srbaQIh1ZCP0Atka8fifDwj6BhQ2f
	 KdtTH5oNFxUk0EppHcp4/YcTvO+KLLrTr6J+ZZ4jSpdeb3Dcx1WtnS2B232pLg5GjLNA6
	 b0RPelyx78aKMrFsgFV2Xcv/cRzcX+70YmzD4JrC44NRF+2VNNQDfHRwhq3xR2GPt+mtN
	 SaR9svYx8/VxhnmcA8KMOtRzTVMmNL5zaBff95LpouFaadsP9UKFs4pbzUFiCoPpKqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797044336;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2ZYn4h1pkTsZd7pkmhR43Yi/1lan8ExPNPXY9haQEC8=;
	b=bYKR8KDo3dCROTL8AT6kIB+oZxnkApN02pHE3vdtw2MpIVQV/FaBhLz6OIt7/AlUfY9X
	 sq0J9jvrNo1LAxD08yvrt57Q3YgCmG2kmUWSR11vMxeVGWtkoBRDeQexcGyZ8QGI+bKvy
	 6U7Is7Goe0goiN4gSupxrNUxk6T3q58SMR2+rvnDYBNm031sRm4h+UxkX8QBIPoYEMvnF
	 iAlPJ9+IWqnFFacuojBoNjfWSwgaSkzwr7Ts5ZwpWSb7hwHt1+03xRRnXGwT0qXSecnSM
	 W5v6vdNPp9TTdtEkt6wisgEklQdFEoWgUWQhvhpSxun2x4vTGrCnbZRbto/C9gi1tPg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797044336;
	bh=2ZYn4h1pkTsZd7pkmhR43Yi/1lan8ExPNPXY9haQEC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BmUJInUuf9/fuO+iH72nXUSFm/xt0IyaCmBeN0vbFth9LwXVyDqpekrADqUhMaf9q
	 BC+KqOx5jdKpkApfSKGFraB12l18VPmGB4iSVmt/ZrXL1OC8O6qPSJzDnT/yw/CFVy
	 bg24yoWB0IIck11QkaF+uVfInWCWRzOgY3V9g64D0lL9XjTFN6644B5N7yjgbyHQf9
	 DqLsAqmPZs/CqfgAQQ6b5f5Walu08AcpRekHf63MuIKqbN1rx1+q+W6L+szcriQG7p
	 unbaqz9GFN12NtlnQF0Vu9RtQGeMHqQOWQvnVPctoVCp8SnLAfLoMncbS4SAnmAH6u
	 Q3f8sM+tcWtQw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0F99F812F5;
	Sat, 12 Dec 2026 02:58:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 977CF762
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8946540BC1
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fjzr8RTFfKR8 for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 02:58:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0B5C140BE6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=urvashi.sharma@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=RnF6wi2c; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=CkycPbGF
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0B5C140BE6
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:50 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC1S5gK1543903
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=2ZYn4h1pkTs
 Zd7pkmhR43Yi/1lan8ExPNPXY9haQEC8=; b=RnF6wi2cq23PnRQJ0l7GbHoDNmX
 v1a+BJkLdQWJcQbqmJbIELloLibSNWxwfgK/jOvLqD0rQcWPIyi5Li8bl3HbJ2WT
 NmBrOyQwfAyPXoq1G5rm+JLHCAFTyOAf+4NT8p/3z5cyShwdI2qTbyWlUFDTb+Qn
 ZbH2Zo5DfNZC/CMDt7Pu9DsqMhq0ZhbcHvNQb0CvuWElNfEE6VvcrAfl2Vp3tp6R
 tVQjF6P3VZY+dTByHuyOBHGmyFXbk2NSuM8A63pvomGrfEYbiHgxv2HHeR+dwpvN
 WTwfKul8LrOgt08K6B2y4ozmfi8KgatFsbkvHlMUNWc9XJdZAAQpOEXZJHg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgq2pschu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 02:58:49 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386c3309469so2542005eec.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 18:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797044329; x=1797649129;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2ZYn4h1pkTsZd7pkmhR43Yi/1lan8ExPNPXY9haQEC8=;
 b=CkycPbGFMDXTp4GcoxM4imDieN2mS33G1dbnGymkDeKepngWepy4/lSbK0n60Sn6qJ
 UbK3mv2psWlKfK0LxWeC60hYtCsraQtgDW9DNLKN5UaEvZ4JNuHEORGTKvVDlnx7QnmY
 ZKaoJGNMQHt3bwGuuw4eONAt50e+S9C3LsNqeOvC1LGCjiFVkViOOi48nRJif01KZiLf
 EhvpfDaOOlWDqJhpd3tP5/4URe9yrHbQbXKoUfISF9DjeNqTsvj1uzIhhIj8kk9K52yL
 20/vz/ivvBUATZh5EjS6FZYnP+ZpFEIVif97nGFM8q82K0ENvQPs5YAvhiQBgOtTdmcE
 bKpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797044329; x=1797649129;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2ZYn4h1pkTsZd7pkmhR43Yi/1lan8ExPNPXY9haQEC8=;
 b=S/GSKxhcAKL3PQJNkqyyd0ETpknRlkNI30SlcVg5Yh+wiDyLu/HKLqUzauRotJpI8Q
 0Vkiy0q58EY+EhWsnpCmtBOkv9hAv7n276CRLTyJYGjCL9QABw5yFkdvyZk4nvnqnYIH
 5RWqABTB0u+tJPxYPEVbHYhlJbOOEbwSfT18OHVxecH580WViVPbz38rIv6zRPZnz54J
 p65bCOVAjpitAtvEunjWUf/xRiTpdUYqmbWWofvGlxRYfX6UDauWd3XGNW4AnF+ffnwi
 dE2hhwFn/e+YA56MlWgiucrl5d4eI7kg2qJymUqLmen1OxbzSlVXE0Sufn/zt0CogHgC
 6g3A==
X-Gm-Message-State: APuU4Z/DypmMd3tSOraSpJaE6mnxLbS6Ea+98g3Od+tSTcoEwN+ZSsm4
 4TgybsdgJsQa1OZluenvA7RF0P6D71sQWi9OFd/8h3KIq+u+HR0ZP2YXxU+m0bJTrlwzSYp1ahC
 ZJOPQ+X6dyVwAje/DDaby+Q/VRPCkCyoOzSwF7Rlgb2sK2sGWr5EEoP60izszbWPMbaKZlzT/H1
 J57EY=
X-Gm-Gg: AZFdTZd8YEhcC+DxBbO9ZtN0G8bH37Y2zt9NgDA1zNyfhpS7PFzUoV8UWDwq0RJ2CGg
 rxRyivhSGMfCIbWxw6jrtUbjtOvGUib3pyNRsbiIMOi0Afq7nlVbfOOHcbFu0iZA6JqHWW/YCA3
 5cR8MbQA70x4mHLJCNPbyC2bwy6Ne96P9Fb1IF7zoF0Pm8krZMSc5lY97XEip0XOt7EyBrj2CZv
 S3y852rA8PoBD5cLWUODqRGAtZfVAW+/INDGeOVRzNW2v+Be/GWBC/lK8VrRLGWD8YZPyZyF+Qf
 mAarUR0/U/hFnczCptghidAmCyzD/qCC/sTyXReu/WI7bTJj47gTzznpPQNmteEC5/C2YmoUsvX
 KUZCJaT/JzDT6fV6u6qdH/NrbJWSk6gOUHTmDvB3F9mDV1qlBmquigZwoaPbUlmag6sMeNA+Z3v
 khnh6SJvCZofxMvywGGGnLZNDPZqgGfA==
X-Received: by 2002:a05:7301:d14:b0:389:9468:48c9 with SMTP id
 5a478bee46e88-389f6038dcfmr614517eec.0.1797044328982; 
 Fri, 11 Dec 2026 18:58:48 -0800 (PST)
X-Received: by 2002:a05:7301:d14:b0:389:9468:48c9 with SMTP id
 5a478bee46e88-389f6038dcfmr614497eec.0.1797044328247; 
 Fri, 11 Dec 2026 18:58:48 -0800 (PST)
Received: from hu-urvashis-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f770a967sm2104213eec.26.2026.12.11.18.58.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 18:58:47 -0800 (PST)
From: Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Digant Shah <digant.shah@oss.qualcomm.com>
Subject: [RFC PATCH 1/3] spl: Add support for loading ELF images
Date: Fri, 11 Dec 2026 18:58:43 -0800
Message-Id: <20261212025845.817597-2-urvashi.sharma@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212025845.817597-1-urvashi.sharma@oss.qualcomm.com>
References: <20261212025845.817597-1-urvashi.sharma@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: z9P-sCjI_fzFq4ltc7YrnAtrf7ThQnkW
X-Authority-Analysis: v=2.4 cv=fN+sTpae c=1 sm=1 tr=0 ts=6b1cb86a cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=MQyyXGngy6FXMHG_uwUA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: z9P-sCjI_fzFq4ltc7YrnAtrf7ThQnkW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAxMSBTYWx0ZWRfX+GbaDaEe8KP+
 h6jd790XO3a/iczdORBnlL5DY0G4CMujxYegCPMoXCwq36FrvzrsBfgzOdZHYWJDZcbWHC5MSZC
 QeaPnCm0ACYGkfYbLk+HmEQPJPeQ6G8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAxMSBTYWx0ZWRfXzDeP392QuGqB
 g0V0/BI0GZupul5+RyBwqRh1Zmjp/4J6Y/KS94yrx22ijesnGhXu1oIpPavMxYNJxluGs5oACp8
 RqW8L5YzGsZ5/uvrCgJgoH4LGK7hFG9dRVnZ2L29gNFPTPu5vQojhldjXk1jF9SKPiimU756k2k
 F174+rcsrk9f3iFL16EOLxQJ2uxoYvuQoK0A/wHayDwaClLmm8Exf0KTfvX/1JAReGC1WK7BR9r
 KDBjZeHSI3JJpDzOc79DigE1x4mmXeBJ8VokgUVOfqKdQuwFFgcJbg2MHNV7/7yFeZ8FV4nTZ4U
 Sq8khxWBa+hG4uesrnCsWnbdQmjiQIjM4aIGpvyXX8Q+xGqfbtBMef8U+MYajEGVpFDR61snhl9
 5gX9dNhzJh5mRRId7P1sdkdTu4y+ZMvTRlgUI9Qw9v/bwcri7oU355O5YnUx/waKjxUbpdjtzJt
 dPq5fvnRkzLH+JvGcEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120011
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

Add an ELF loader for SPL, enabled with CONFIG_SPL_LOAD_ELF. It lets a
board load a next stage that is built as an ELF directly from storage,
without converting it to a flat binary or FIT first. The loader parses
the ELF header and program headers of an ET_EXEC image and loads each
PT_LOAD segment to its physical address. Any memsz beyond filesz is
zeroed and the cache is flushed. The entry point is returned in
spl_image.

Both ELF32 and ELF64 images are supported, provided they have the same
endianness as the host. All offsets and sizes are checked against the
image size (when known) and against ulong overflow before anything is
read or written.

Devices which can only read whole blocks are handled by reading the
unaligned head and tail data through a bounce buffer, so nothing outside
the segment is written.

CONFIG_SPL_LOAD_ELF depends on SPL_FRAMEWORK and on SPL malloc, which is
used for the program headers and the bounce buffer.

Only the entry point is reported. load_addr, size and os are left alone,
since an ELF can have several segments.

Add a MAINTAINERS entry for the new files.

Signed-off-by: Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
---
 MAINTAINERS          |   6 +
 common/spl/Kconfig   |   8 ++
 common/spl/Makefile  |   1 +
 common/spl/spl_elf.c | 288 +++++++++++++++++++++++++++++++++++++++++++
 include/spl.h        |  14 +++
 include/spl_elf.h    | 110 +++++++++++++++++
 6 files changed, 427 insertions(+)
 create mode 100644 common/spl/spl_elf.c
 create mode 100644 include/spl_elf.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 9cac4e2e687..1425d951c87 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1674,6 +1674,12 @@ F:	include/spi_flash.h
 F:	include/linux/mtd/cfi.h
 F:	include/linux/mtd/spi-nor.h
 
+SPL ELF LOADER
+M:	Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>
+S:	Maintained
+F:	common/spl/spl_elf.c
+F:	include/spl_elf.h
+
 SPMI
 M:	Mateusz Kulikowski <mateusz.kulikowski@gmail.com>
 S:	Maintained
diff --git a/common/spl/Kconfig b/common/spl/Kconfig
index 21648c09e92..1560b93e502 100644
--- a/common/spl/Kconfig
+++ b/common/spl/Kconfig
@@ -312,6 +312,14 @@ config SPL_LOAD_BLOCK
 	  Support loading images from block devices. This adds a bl_len member
 	  to struct spl_load_info.
 
+config SPL_LOAD_ELF
+	bool "Support loading ELF images in SPL"
+	depends on SPL_FRAMEWORK
+	depends on SPL_SYS_MALLOC || SPL_SYS_MALLOC_F
+	help
+	  Load the ELF segments of an ELF executable to their physical
+	  addresses. Needs malloc() in SPL.
+
 config SPL_BOOTROM_SUPPORT
 	bool "Support returning to the BOOTROM (from SPL)"
 	select SPL_LOAD_BLOCK if MACH_IMX
diff --git a/common/spl/Makefile b/common/spl/Makefile
index 710463f2a3b..29633df9bb0 100644
--- a/common/spl/Makefile
+++ b/common/spl/Makefile
@@ -16,6 +16,7 @@ obj-$(CONFIG_$(PHASE_)RELOC_LOADER) += spl_reloc.o
 obj-$(CONFIG_$(PHASE_)NOR_SUPPORT) += spl_nor.o
 obj-$(CONFIG_$(PHASE_)XIP_SUPPORT) += spl_xip.o
 obj-$(CONFIG_$(PHASE_)YMODEM_SUPPORT) += spl_ymodem.o
+obj-$(CONFIG_$(PHASE_)LOAD_ELF) += spl_elf.o
 ifndef CONFIG_SPL_UBI
 obj-$(CONFIG_$(PHASE_)NAND_SUPPORT) += spl_nand.o
 obj-$(CONFIG_$(PHASE_)ONENAND_SUPPORT) += spl_onenand.o
diff --git a/common/spl/spl_elf.c b/common/spl/spl_elf.c
new file mode 100644
index 00000000000..f9694243417
--- /dev/null
+++ b/common/spl/spl_elf.c
@@ -0,0 +1,288 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Load ELF executables in SPL
+ */
+
+#include <cpu_func.h>
+#include <elf.h>
+#include <errno.h>
+#include <log.h>
+#include <malloc.h>
+#include <mapmem.h>
+#include <memalign.h>
+#include <spl.h>
+#include <spl_elf.h>
+#include <asm/cache.h>
+#include <linux/kernel.h>
+
+/*
+ * info->read() only does whole blocks, so unaligned head/tail data is read
+ * into a bounce buffer and copied. Nothing outside [dst, dst + len) is written.
+ */
+static int spl_elf_read(struct spl_load_info *info, struct spl_elf_info *elf,
+			ulong pos, void *dst, size_t len)
+{
+	const ulong bl = spl_get_bl_len(info);
+	u8 *d = dst;
+
+	if (!len)
+		return 0;
+
+	if (bl == 1)
+		return info->read(info, pos, len, dst) < len ? -EIO : 0;
+
+	while (len) {
+		ulong head = pos - ALIGN_DOWN(pos, bl);
+		size_t n;
+
+		if (!head && len >= bl &&
+		    IS_ALIGNED((ulong)d, ARCH_DMA_MINALIGN)) {
+			n = ALIGN_DOWN(len, bl);
+			if (info->read(info, pos, n, d) < n)
+				return -EIO;
+		} else {
+			if (!elf->bounce) {
+				elf->bounce = malloc_cache_aligned(bl);
+				if (!elf->bounce)
+					return -ENOMEM;
+			}
+			n = min_t(size_t, bl - head, len);
+			if (info->read(info, pos - head, bl, elf->bounce) <
+			    head + n)
+				return -EIO;
+			memcpy(d, (u8 *)elf->bounce + head, n);
+		}
+		d += n;
+		pos += n;
+		len -= n;
+	}
+
+	return 0;
+}
+
+static int spl_elf_check_ehdr(struct spl_elf_info *elf)
+{
+	const Elf32_Ehdr *e32 = &elf->ehdr.e32;
+	const Elf64_Ehdr *e64 = &elf->ehdr.e64;
+	unsigned int phnum;
+	size_t phentsize;
+
+	if (!IS_ELF(*e32)) {
+		log_debug("Not an ELF image\n");
+		return -ENOEXEC;
+	}
+
+	/* We assume the image has the same endianness as the host */
+	if (e32->e_ident[EI_DATA] !=
+	    (IS_ENABLED(CONFIG_SYS_BIG_ENDIAN) ? ELFDATA2MSB : ELFDATA2LSB)) {
+		log_debug("Unsupported ELF endianness\n");
+		return -ENOEXEC;
+	}
+
+	switch (e32->e_ident[EI_CLASS]) {
+	case ELFCLASS32:
+		if (e32->e_type != ET_EXEC)
+			return -ENOEXEC;
+		phentsize = sizeof(Elf32_Phdr);
+		if (e32->e_phentsize != phentsize)
+			return -ENOEXEC;
+		phnum = e32->e_phnum;
+		break;
+	case ELFCLASS64:
+		if (e64->e_type != ET_EXEC || (ulong)e64->e_entry != e64->e_entry)
+			return -ENOEXEC;
+		phentsize = sizeof(Elf64_Phdr);
+		if (e64->e_phentsize != phentsize)
+			return -ENOEXEC;
+		phnum = e64->e_phnum;
+		break;
+	default:
+		return -ENOEXEC;
+	}
+
+	if (!phnum) {
+		log_debug("Bad number of program headers: %u\n", phnum);
+		return -ENOEXEC;
+	}
+	elf->phsize = phnum * phentsize;
+
+	return 0;
+}
+
+void spl_elf_free(struct spl_elf_info *elf)
+{
+	free(elf->phdr);
+	free(elf->bounce);
+	elf->phdr = NULL;
+	elf->bounce = NULL;
+}
+
+int spl_elf_read_ehdr(struct spl_load_info *info, size_t offset, size_t size,
+		      const void *hdr, struct spl_elf_info *elf)
+{
+	int ret = 0;
+
+	memset(elf, 0, sizeof(*elf));
+	elf->offset = offset;
+	elf->size = size;
+
+	if (hdr)
+		memcpy(&elf->ehdr, hdr, sizeof(elf->ehdr));
+	else
+		ret = spl_elf_read(info, elf, offset, &elf->ehdr,
+				   sizeof(elf->ehdr));
+	if (!ret)
+		ret = spl_elf_check_ehdr(elf);
+	if (ret)
+		spl_elf_free(elf);
+
+	return ret;
+}
+
+/* Check that [start, start + len) is inside the ELF and fits in a ulong */
+static bool spl_elf_in_range(struct spl_elf_info *elf, u64 start, u64 len)
+{
+	if (elf->size && (start > elf->size || len > elf->size - start))
+		return false;
+
+	return start <= ULONG_MAX - elf->offset &&
+	       len <= ULONG_MAX - elf->offset - start;
+}
+
+static int spl_elf_read_phdrs(struct spl_load_info *info,
+			      struct spl_elf_info *elf, int class, u64 phoff)
+{
+	void *buf;
+	int ret;
+
+	if (elf->ehdr.e32.e_ident[EI_CLASS] != class ||
+	    !spl_elf_in_range(elf, phoff, elf->phsize))
+		return -EINVAL;
+
+	buf = malloc(elf->phsize);
+	if (!buf)
+		return -ENOMEM;
+
+	ret = spl_elf_read(info, elf, elf->offset + phoff, buf, elf->phsize);
+	if (ret) {
+		free(buf);
+		return ret;
+	}
+	elf->phdr = buf;
+
+	return 0;
+}
+
+static int spl_elf_load_seg(struct spl_load_info *info,
+			    struct spl_elf_info *elf, u64 off, u64 paddr,
+			    u64 filesz, u64 memsz)
+{
+	ulong start;
+	void *dst;
+	int ret;
+
+	if (filesz > memsz || !spl_elf_in_range(elf, off, filesz) ||
+	    memsz > ULONG_MAX || paddr > ULONG_MAX - memsz) {
+		log_debug("Invalid segment at %llx\n", paddr);
+		return -EINVAL;
+	}
+
+	log_debug("Loading segment: paddr %llx filesz %llx memsz %llx\n",
+		  paddr, filesz, memsz);
+	dst = map_sysmem(paddr, memsz);
+	ret = spl_elf_read(info, elf, elf->offset + off, dst, filesz);
+	if (!ret)
+		memset(dst + filesz, 0, memsz - filesz);
+	unmap_sysmem(dst);
+	if (ret)
+		return ret;
+
+	start = rounddown(paddr, ARCH_DMA_MINALIGN);
+	flush_cache(start, roundup(paddr + memsz, ARCH_DMA_MINALIGN) - start);
+
+	return 0;
+}
+
+int spl_elf32_read_phdrs(struct spl_load_info *info, struct spl_elf_info *elf)
+{
+	return spl_elf_read_phdrs(info, elf, ELFCLASS32, elf->ehdr.e32.e_phoff);
+}
+
+int spl_elf64_read_phdrs(struct spl_load_info *info, struct spl_elf_info *elf)
+{
+	return spl_elf_read_phdrs(info, elf, ELFCLASS64, elf->ehdr.e64.e_phoff);
+}
+
+int spl_elf32_load_segs(struct spl_load_info *info, struct spl_elf_info *elf)
+{
+	const Elf32_Phdr *ph = elf->phdr;
+	bool loaded = false;
+	int i, ret;
+
+	if (elf->ehdr.e32.e_ident[EI_CLASS] != ELFCLASS32 || !ph)
+		return -EINVAL;
+
+	for (i = 0; i < elf->ehdr.e32.e_phnum; i++, ph++) {
+		if (ph->p_type != PT_LOAD || !ph->p_memsz)
+			continue;
+
+		ret = spl_elf_load_seg(info, elf, ph->p_offset, ph->p_paddr,
+				       ph->p_filesz, ph->p_memsz);
+		if (ret)
+			return ret;
+		loaded = true;
+	}
+
+	return loaded ? 0 : -ENOEXEC;
+}
+
+int spl_elf64_load_segs(struct spl_load_info *info, struct spl_elf_info *elf)
+{
+	const Elf64_Phdr *ph = elf->phdr;
+	bool loaded = false;
+	int i, ret;
+
+	if (elf->ehdr.e32.e_ident[EI_CLASS] != ELFCLASS64 || !ph)
+		return -EINVAL;
+
+	for (i = 0; i < elf->ehdr.e64.e_phnum; i++, ph++) {
+		if (ph->p_type != PT_LOAD || !ph->p_memsz)
+			continue;
+
+		ret = spl_elf_load_seg(info, elf, ph->p_offset, ph->p_paddr,
+				       ph->p_filesz, ph->p_memsz);
+		if (ret)
+			return ret;
+		loaded = true;
+	}
+
+	return loaded ? 0 : -ENOEXEC;
+}
+
+int spl_load_elf(struct spl_image_info *spl_image, struct spl_load_info *info,
+		 size_t size, size_t offset, const void *hdr)
+{
+	struct spl_elf_info elf;
+	int ret;
+
+	ret = spl_elf_read_ehdr(info, offset, size, hdr, &elf);
+	if (ret)
+		return ret;
+
+	if (elf.ehdr.e32.e_ident[EI_CLASS] == ELFCLASS64) {
+		ret = spl_elf64_read_phdrs(info, &elf);
+		if (!ret)
+			ret = spl_elf64_load_segs(info, &elf);
+	} else {
+		ret = spl_elf32_read_phdrs(info, &elf);
+		if (!ret)
+			ret = spl_elf32_load_segs(info, &elf);
+	}
+	if (!ret)
+		spl_image->entry_point =
+			elf.ehdr.e32.e_ident[EI_CLASS] == ELFCLASS64 ?
+			elf.ehdr.e64.e_entry : elf.ehdr.e32.e_entry;
+	spl_elf_free(&elf);
+
+	return ret;
+}
diff --git a/include/spl.h b/include/spl.h
index 65a6b86540a..7b871b2fb33 100644
--- a/include/spl.h
+++ b/include/spl.h
@@ -580,6 +580,20 @@ int spl_load_legacy_img(struct spl_image_info *spl_image,
 int spl_load_imx_container(struct spl_image_info *spl_image,
 			   struct spl_load_info *info, ulong offset);
 
+/**
+ * spl_load_elf() - load an ELF for SPL
+ *
+ * @spl_image: Returns the entry point
+ * @info: Information about the load state
+ * @size: Size of the ELF in bytes, or 0 if unknown
+ * @offset: Offset of the ELF within the device, in bytes
+ * @hdr: Already-read start of the ELF, or NULL to read it from the device
+ *
+ * Return: 0 if OK, -ve on error
+ */
+int spl_load_elf(struct spl_image_info *spl_image, struct spl_load_info *info,
+		 size_t size, size_t offset, const void *hdr);
+
 /* SPL common functions */
 void preloader_console_init(void);
 u32 spl_boot_device(void);
diff --git a/include/spl_elf.h b/include/spl_elf.h
new file mode 100644
index 00000000000..9eda7d10c82
--- /dev/null
+++ b/include/spl_elf.h
@@ -0,0 +1,110 @@
+/* SPDX-License-Identifier: GPL-2.0+ */
+/*
+ * Helpers for loading ELF executables in SPL
+ */
+#ifndef _SPL_ELF_H_
+#define _SPL_ELF_H_
+
+#include <elf.h>
+#include <spl.h>
+
+/**
+ * struct spl_elf_info - Parsed ELF headers
+ *
+ * @ehdr: Copy of the ELF header. Use @ehdr.e32.e_ident for fields common to
+ *	both classes
+ * @phdr: Program header table (Elf32_Phdr or Elf64_Phdr array with e_phnum
+ *	entries), set by spl_elf32_read_phdrs() or spl_elf64_read_phdrs()
+ * @phsize: Size of the program header table in bytes
+ * @bounce: Internal block buffer for unaligned reads
+ * @offset: Offset of the ELF within the device, in bytes
+ * @size: Size of the ELF in bytes, or 0 if unknown
+ *
+ * @ehdr, @phsize, @offset and @size are set by spl_elf_read_ehdr(). Release
+ * with spl_elf_free().
+ */
+struct spl_elf_info {
+	union {
+		Elf32_Ehdr e32;
+		Elf64_Ehdr e64;
+	} ehdr;
+	void *phdr;
+	u32 phsize;
+	void *bounce;
+	size_t offset;
+	size_t size;
+};
+
+/**
+ * spl_elf_read_ehdr() - Read and validate the ELF header
+ *
+ * On success the caller must call spl_elf_free(), even if a later step fails.
+ *
+ * @info: Load state
+ * @offset: Offset of the ELF within the device, in bytes
+ * @size: Size of the ELF in bytes, or 0 if unknown
+ * @hdr: Already-read start of the ELF (at least sizeof(Elf64_Ehdr) bytes),
+ *	or NULL to read it from the device
+ * @elf: Returns the parsed header
+ *
+ * Return: 0 if OK, -ENOEXEC if not a supported ELF, other -ve on error
+ */
+int spl_elf_read_ehdr(struct spl_load_info *info, size_t offset, size_t size,
+		      const void *hdr, struct spl_elf_info *elf);
+
+/**
+ * spl_elf32_read_phdrs() - Read the program headers of an ELF32
+ *
+ * @info: Load state
+ * @elf: ELF to read the program headers of, as set up by
+ *	spl_elf_read_ehdr(). Its @phdr is set on success
+ *
+ * Return: 0 if OK, -ve on error
+ */
+int spl_elf32_read_phdrs(struct spl_load_info *info, struct spl_elf_info *elf);
+
+/**
+ * spl_elf64_read_phdrs() - Read the program headers of an ELF64
+ *
+ * @info: Load state
+ * @elf: ELF to read the program headers of, as set up by
+ *	spl_elf_read_ehdr(). Its @phdr is set on success
+ *
+ * Return: 0 if OK, -ve on error
+ */
+int spl_elf64_read_phdrs(struct spl_load_info *info, struct spl_elf_info *elf);
+
+/**
+ * spl_elf32_load_segs() - Load the PT_LOAD segments of an ELF32
+ *
+ * Data goes to p_paddr, the rest up to p_memsz is zeroed and the cache is
+ * flushed.
+ *
+ * @info: Load state
+ * @elf: ELF to load, with its program headers already read
+ *
+ * Return: 0 if OK, -ENOEXEC if there is nothing to load, other -ve on error
+ */
+int spl_elf32_load_segs(struct spl_load_info *info, struct spl_elf_info *elf);
+
+/**
+ * spl_elf64_load_segs() - Load the PT_LOAD segments of an ELF64
+ *
+ * Data goes to p_paddr, the rest up to p_memsz is zeroed and the cache is
+ * flushed.
+ *
+ * @info: Load state
+ * @elf: ELF to load, with its program headers already read
+ *
+ * Return: 0 if OK, -ENOEXEC if there is nothing to load, other -ve on error
+ */
+int spl_elf64_load_segs(struct spl_load_info *info, struct spl_elf_info *elf);
+
+/**
+ * spl_elf_free() - Release the memory held by an ELF
+ *
+ * @elf: ELF whose program headers and bounce buffer are to be freed
+ */
+void spl_elf_free(struct spl_elf_info *elf);
+
+#endif /* _SPL_ELF_H_ */
-- 
2.34.1

