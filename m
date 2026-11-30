Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49A8606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 10:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ALMDdq59;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mcbwid/p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X5ebwfyl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A222A606EB;
	Mon, 30 Nov 2026 10:05:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0lhyMpIu7l2n; Mon, 30 Nov 2026 10:05:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9FA0D6069D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796033112;
	b=kgaLTykEPgv4n/HJ9py6rdttdhDvqitTsuE0kHcIhdoRdEwF7aQDhqR8n/4JazvuEUoo
	 fz73CJsygcOfWM4gXZhdfA8NwTCC1LGuxbZjPusG1qnV291I0xxHzU2PJWW6L7C2kYIa5
	 pvUeYmAT8A1nNvsr6nwsk663AxlTWNXjZ3f/K7Apa4C+vf6rvWn4LB3EFP4YkTW4CNdWV
	 umg/iQVSnGBJNHTkkdy3c9RXEnUyaFQxUJd/rChMP7TVr6RBb9KJwZ7HwsJgyyPxeTblF
	 DudZEtXOygJceSVq2jWuU15jF45W9w1HGCliR20h5rn+WHRdNbGCVpwQZjGt7eeKcrw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796033112;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7SKsobZbWIIo3Nz2NS6Bol6YvkCOVnJxRMFfqdjbG7o=;
	b=JdCdyYMz0xMk//+GJEddv7ZuMqtrE3i9VMA78ZCWb8x1JCKYCLdUQSwovIItyUp7Dw9B
	 AoOpVQR7IehkqAGG74NHrvpXNUXUVk9Cx2GQ0AFnQT0gw539CXMEtQszQHnNEQ8M5FrSf
	 M2xIXcpM0eMjaogPY5IQ6duJrYiTfhzo8Ohqy3iQ4QDmIROWXd/StmA7+CoKeUyHCCwY1
	 EYl2RjV27J3SQig/vn7dVVwt9uUfOO9VZT6dsasNbq0tyaskLfqxz0QM+UWdibE9MABlp
	 6/tJXSBSY/xOOgFepfcbDC8LZG1B+KmyJ4zwy5h/sFSHCzMnxnGnkz4I8tDnvYab+8w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796033112;
	bh=7SKsobZbWIIo3Nz2NS6Bol6YvkCOVnJxRMFfqdjbG7o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ALMDdq59tjYRuVk9Y6SRTktT3RnL3ORcV/tm4o5uFGSr97TXGOOgwZ0EQqiILi4Li
	 lvZDnxbFT6lA1HMK71ukxc6TDBIiWwePTAqoD7JOvQ4Wf5k+RNtAOt1t2aUF2jfmIn
	 K44G62oSyCIuAj2hx3VMjm/TfkUwDXRHprunuvTMx43JUhw65GCxRgdAaxQymwhbAP
	 PTkdwoVvY9cZMGUUnsQ23gJwniTQGIGjKbH3IjnDgJVbeTVHKnVeTPMheJ6VjKsT65
	 cuAi7xKkzMZc9bJ1oijMfLFH/SNlXczMy+jT8WYOTj42ulVdZCH2ORU2jhv1/UanQ2
	 N8lhgCOcGt73Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9FA0D6069D;
	Mon, 30 Nov 2026 10:05:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 637B2712
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:05:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5474E405E0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:05:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MyjCirC37LMF for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 10:05:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 52B60405E3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=mcbwid/p; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=X5ebwfyl
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 52B60405E3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:05:08 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU9VHxo367495
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:05:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7SKsobZbWIIo3Nz2NS6Bol6YvkCOVnJxRMFfqdjbG7o=; b=mcbwid/pT6WE1yG2
 mwVoOSm/BlqxSeuqMjPC4ESrC7fCRP7RMGAC1CZF4I7ejMh82K/DYgRl0AFb4unb
 Fvq9kBAC4TqPvj+FRklsyEWpxJHVJKI3GuCWovpGt3EAbz49vO60Qg4w9lRJUIdi
 vv26x+b/6FiVa1RX2QeEgSWDVsW8yPmTQFo2gTT+a8zBJLLaG/TR02sD9Nizg76R
 UO48WMf96iPfnmLqJ4EX99Ar0Addwi4D/4UvzSF/QY5RuoUxqTHsvcEKUbykOml2
 sraHdfsvKIPPkTczPIZ3MNnL7tlGiumWcKSnB/JyB2WvOorYvpupIPnSg652rEni
 HRC0bQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1shxd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:05:07 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-386a0f79047so11446954eec.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 02:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796033106; x=1796637906;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7SKsobZbWIIo3Nz2NS6Bol6YvkCOVnJxRMFfqdjbG7o=;
 b=X5ebwfylBzooDoRMD4sAwQhXds7eqGfS2xkfAwn0H62+xeET5+FFlym+vWaFX1LAuV
 PCYZp7k8YVEha0a/PgM2yLJwh5YXHRd5tlbjzaB5CyYVAuKHZc4/9dus2Whu3N+oOq80
 OTA9Qito0FU1x3ZeV2hoILKlTVM44owyXth/emYPLZWfEAE8J2UcGgYXN7SNwGOb9+k6
 Enod73Pz7PmLmn+ROYHF0d++pj+Iv4AytZ/Ha7zQkqqKAAqgtULdWppy+kXXdkg/7kNs
 UROK3uMwt2FQXceF4VmHOlHrbz4Pesa5B4jXqqCh2dWRGSU664as4NgzKSsBD+V321+C
 qW/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796033106; x=1796637906;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7SKsobZbWIIo3Nz2NS6Bol6YvkCOVnJxRMFfqdjbG7o=;
 b=IIKAZ2qZEd5GY1tfoOqvskFC6w9m0FQ57lf6LgNp/FaUAvmv7a9ujdzWjU1/um9Ib5
 pce5z/Gyw7H0MlS6kchM8xdU9Y8rDtA6GmWYPC633Iqvj24GaAFOfgjxFVuInEDSxI4Y
 tPxRGoTBKme6KnUMeaYQFGv9VeEFuQQhgAK0iLAOL+2FX2fcro0K6eRGFvdU6DVfiOtk
 JNvfwFsrH7McL0FZlnyRA0zq0X1jVJC4RuYL6p2lga14gKwJjw/IlG7xB3l4NSVT6jjV
 SOKfj0abmyyMCCiaDiIrZGnS+wseSenFlIfzyDHqr/0YAJLkHoYphUqs14dfIxJqvdaz
 X9hA==
X-Gm-Message-State: APuU4Z87z5+6SxKKGe6+RZ1tFcUc2gL/xAgItL3/JNIXrWyhbNhQ4Ivh
 pA7QjVLiZkh8gjvDMX4ogLSoZsTCCW/IHXZ0vHjmxxX2za89YsSUvOQXuBk3AdNSteCHj3xCC5P
 YJYtSciWIyFFzwLlknQ6tGVVccwqALVdEvH3a4nctl2IrdoU4lM8x87cS+qWAyHPzAwr50CA=
X-Gm-Gg: AZFdTZcDQMrponO8K6fdX1BkPMLsnfHforSNSgrau00YezW+S3Q+qo7YunXlDAqaSiW
 htOGS++1ZOksfjPzCfAr07x5X5CI5YhQC2NgbzrXVw3MXZsT2QEZX6ND1FEEvRHUjJlulyiDutU
 fdED35ya83EpNSlg7ofzT+zuCUBSllBWhrWDbUOjsUgvYqNqJa8QLfOykC6zrxiw+DmDnjFcMpD
 YLJXLQ2WZi9xVP25YIcCVaU6cOBluLxhYjUDxMzr7s8+tj80lk2zf6/uY1ELNFGXfSxyoZS1ZwS
 Iaycmtn0+G0PQTe6AUwbUoQAamCYRQ5wOI4xMIKbCXTGvtoPs9apAYfuJRfkFZPm9zvqhONZERr
 l6FATWvkjNDQw/6ACT9/RSngPtE63icJEwSW2kKzjEVFKYCzW6NdcKCD+YTPNQLwCqJ7wcAR8W3
 OICeJMIxDsZJGQbwe43KUHwnE3hpW1B9Y4sMU+xSQYxe2ozScXpxR2VKsqO/KMso9sgE1dd6sZh
 /Fs9g==
X-Received: by 2002:a05:7301:e103:b0:385:496e:80ac with SMTP id
 5a478bee46e88-3856fe59334mr36146259eec.8.1796033106339; 
 Mon, 30 Nov 2026 02:05:06 -0800 (PST)
X-Received: by 2002:a05:7301:e103:b0:385:496e:80ac with SMTP id
 5a478bee46e88-3856fe59334mr36146225eec.8.1796033105822; 
 Mon, 30 Nov 2026 02:05:05 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38707b612cbsm22660137eec.4.2026.11.30.02.05.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:05:05 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:34:47 +0530
Subject: [PATCH 1/2] disk: part_efi: move the backup GPT to the end of the disk
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-gpt-fit-image-to-disk-v1-1-9de516d88948@oss.qualcomm.com>
References: <20261130-gpt-fit-image-to-disk-v1-0-9de516d88948@oss.qualcomm.com>
In-Reply-To: <20261130-gpt-fit-image-to-disk-v1-0-9de516d88948@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Alexey Charkov <alchark@flipper.net>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Denis Mukhin <dmukhin@ford.com>, Carlo Caione <ccaione@baylibre.com>,
 Peng Fan <peng.fan@nxp.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796033098; l=4848;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=FlXSkFFEj3XnFkkkmm8ccSS6rafyLAUYEpKvZYf9pgQ=;
 b=cnst13WALDb/PgnzfnQ4Wm7JTrltW8GQFvTs7uyZPfLDWPJ9JdsFimC55A+Drs/BeQQuDMwWS
 21ZYhS1cZyqBE7opcxL1kVwt71PTsS6CtmJE8Ln6qWt893zp1kQINc8
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d4a53 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=6nLpGYkyujnilT7vmPQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 3Y96UDHPRfVfVmZZNhr7YjoXFVFxIxZA
X-Proofpoint-GUID: 3Y96UDHPRfVfVmZZNhr7YjoXFVFxIxZA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX5juNdMQZgoxE
 GvnCq74rpoof1DvCJwDJS3K31jVKmyV74r2LWMwk3E/pxrlw2RlRDAOP6H3uU/TM104KaNSKtyo
 rvODZDWE6K0zXDt4/wilJ4324tFAghcWWNTU5O4Yw7DDiCrZ5Zkp0hAG0N61vbHNty1Li7ObwsT
 o8kbDppubyYRiM+P+pM4JCs7RcTL45lTYtRcEXGEqmWRigj/U+UuGPAbLq32Z+fp7VM5dBTCpaU
 ikN9NKBH8y/Y/lrzzow8rgw3cYnYaNpI6GifigbJJgTM6B8+MC/42R2ctXYUUdlD27p2AZ5q9EV
 MzTlR7yJ/29BS6JMfOQdy1rxp8ao3zGq7TDXuuOVKDuSJD0w2VQICPUpbkOdb4vWNgEKrOaq8bS
 BeCt0DyOyKluWZQ3Z6MFC1eIhXTEz2S8CF8klXVR6m8YUfDx7TxUIBvukDa5NUEPs61jIpYG2C8
 2Q2RqbA1PL69l5iiH6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXyIhfDxmsjacn
 Eo+P/jLU9oMYyYiPodNQmemvjKU77DKXhBpnJTwyPbzFtzZUS7PeH4wr+U1R1VkOqHTOzMsEavb
 PTTx6NR7OscOjKT2x6eNBDS0cr7PU0Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039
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

write_mbr_and_gpt_partitions(), used by "fastboot flash gpt", writes
the backup GPT wherever the image's alternate_lba and last_usable_lba
point. A GPT image is often generated without knowing the exact size
of the disk it is flashed to, so these fields need not match the
device. The backup GPT then lands in the middle of the disk, possibly
inside a partition, and flashing that partition overwrites it.

If alternate_lba is not the last block, move it there and recompute
last_usable_lba to end below the backup entry array. Refuse the write
if any partition ends past the new last_usable_lba.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
 disk/part_efi.c | 73 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++-
 include/part.h  |  5 ++++
 2 files changed, 77 insertions(+), 1 deletion(-)

diff --git a/disk/part_efi.c b/disk/part_efi.c
index d8751297fbe..7706d98d7cb 100644
--- a/disk/part_efi.c
+++ b/disk/part_efi.c
@@ -28,6 +28,7 @@
 #include <linux/compiler.h>
 #include <linux/ctype.h>
 #include <linux/printk.h>
+#include <linux/sizes.h>
 #include <u-boot/crc.h>
 
 /* GUID for basic data partitons */
@@ -937,13 +938,79 @@ int is_valid_gpt_buf(struct blk_desc *desc, void *buf)
 	return 0;
 }
 
+/**
+ * gpt_fit_to_disk() - fit the GPT from an image to the size of the disk
+ *
+ * @desc:	block device descriptor
+ * @gpt_h:	primary GPT header taken from the image
+ * @gpt_e:	partition entry array taken from the image
+ *
+ * A GPT image is usually generated for a nominal disk size rather than for
+ * the device it ends up on, so its backup header can point somewhere in the
+ * middle of the disk. Move the backup header to the last block of @desc and
+ * set last_usable_lba to end just before the backup entry array. The UEFI
+ * specification asks for at least 16 KiB to be reserved for that array, so
+ * reserve that much even if the image declares fewer entries.
+ *
+ * Return: 0 on success, -ENOSPC if the partitions do not fit on @desc
+ */
+static int gpt_fit_to_disk(struct blk_desc *desc, gpt_header *gpt_h,
+			   gpt_entry *gpt_e)
+{
+	u32 num = le32_to_cpu(gpt_h->num_partition_entries);
+	u32 esz = le32_to_cpu(gpt_h->sizeof_partition_entry);
+	u64 first_usable = le64_to_cpu(gpt_h->first_usable_lba);
+	u64 alternate = (u64)desc->lba - 1;
+	u64 last_usable, reserve;
+	u32 calc_crc32;
+	int i;
+
+	if (le64_to_cpu(gpt_h->alternate_lba) == alternate)
+		return 0;
+
+	reserve = DIV_ROUND_UP(max_t(u64, (u64)num * esz, SZ_16K),
+			       desc->blksz);
+	if (alternate < first_usable + reserve + 1) {
+		log_err("GPT: disk of " LBAF " blocks is too small\n",
+			desc->lba);
+		return -ENOSPC;
+	}
+	last_usable = alternate - reserve - 1;
+
+	for (i = 0; i < num; i++) {
+		if (!is_pte_valid(&gpt_e[i]))
+			continue;
+
+		if (le64_to_cpu(gpt_e[i].ending_lba) > last_usable) {
+			log_err("GPT: partition %d ends at %llu, past the last usable block %llu\n",
+				i + 1, le64_to_cpu(gpt_e[i].ending_lba),
+				last_usable);
+			return -ENOSPC;
+		}
+	}
+
+	log_debug("GPT: backup header %llu -> %llu, last usable block %llu -> %llu\n",
+		  le64_to_cpu(gpt_h->alternate_lba), alternate,
+		  le64_to_cpu(gpt_h->last_usable_lba), last_usable);
+
+	gpt_h->alternate_lba = cpu_to_le64(alternate);
+	gpt_h->last_usable_lba = cpu_to_le64(last_usable);
+
+	gpt_h->header_crc32 = 0;
+	calc_crc32 = efi_crc32((const unsigned char *)gpt_h,
+			       le32_to_cpu(gpt_h->header_size));
+	gpt_h->header_crc32 = cpu_to_le32(calc_crc32);
+
+	return 0;
+}
+
 int write_mbr_and_gpt_partitions(struct blk_desc *desc, void *buf)
 {
 	gpt_header *gpt_h;
 	gpt_entry *gpt_e;
 	int gpt_e_blk_cnt;
 	lbaint_t lba;
-	int cnt;
+	int cnt, ret;
 
 	if (is_valid_gpt_buf(desc, buf))
 		return -1;
@@ -957,6 +1024,10 @@ int write_mbr_and_gpt_partitions(struct blk_desc *desc, void *buf)
 				   le32_to_cpu(gpt_h->sizeof_partition_entry)),
 				  desc);
 
+	ret = gpt_fit_to_disk(desc, gpt_h, gpt_e);
+	if (ret)
+		return ret;
+
 	/* write MBR */
 	lba = 0;	/* MBR is always at 0 */
 	cnt = 1;	/* MBR (1 block) */
diff --git a/include/part.h b/include/part.h
index 1dc510cb6b1..4056164f8a3 100644
--- a/include/part.h
+++ b/include/part.h
@@ -601,6 +601,11 @@ int is_valid_gpt_buf(struct blk_desc *desc, void *buf);
 /**
  * write_mbr_and_gpt_partitions() - write MBR, Primary GPT and Backup GPT
  *
+ * If the image in @buf was made for a disk of a different size, the backup
+ * GPT is moved to the last block of @desc and last_usable_lba is adjusted to
+ * match. The write fails if a partition in the image ends past the new
+ * last_usable_lba.
+ *
  * @desc:	block device descriptor
  * @buf:	buffer which contains the MBR and Primary GPT info
  *

-- 
2.34.1

