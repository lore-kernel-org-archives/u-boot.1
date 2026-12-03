Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9066C606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 11:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OR2rQ1gn;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWiW6qUK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I4T42Tom
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5A4A48604D;
	Thu,  3 Dec 2026 11:42:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gtb3En5l_X3w; Thu,  3 Dec 2026 11:42:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7AA35864DE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796298149;
	b=NoKPws29Q+b0wUBifY4SE+JAD0OxmDXTZM/RZ3ZGKlhYEs9Z25yGbAzaotZevvpW1YVk
	 WDXV9RHoai9PpdfL7veOYRVNvPdr/gsvKN/RKsNCCKofONyHdkc8LaCFInUEuqh2edk7m
	 eQ7eeBo9+xNMeDdJeKerJ/GGVaY6ICPqjcQaM0yNXtcENxCZlI8Wm7GkcMPqZdGQ9Y1qn
	 hWXVZ7XalFk9lrvuYot/9iJGqM+J1IMdRQPWU/V2bZcVe/hjQqv4todvmxmCg1zXpngyL
	 edl12Gpz1TfmiUIL/EC5pg3nm0Ndog0RO2XWc2UFYi5ag8ToQPKtacJnftbQeQiHG4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796298149;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:X-Google-Original-From:To:
	 Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zGms61yBCu+ViLZ+ymjQhtghtxe+t0IHyQ0NidPBZHA=;
	b=br1d0GGm3a8BbuktvnTZvRfYf9e+959Vksi1d+BnzFRIg8eSF5RUkCvypLdhrKaaIIcy
	 7VTxnGUqlJOWnCXzV8e1MFQXHLEU39XWIUv9aj+bFNOjdFOOHRSV311TCu/iDq0KxGB6I
	 i2jg7oENGU9Td3oqCcCqmx6xEU5IjOSZhYd5cz/tg+CauXkxtk/RAmVAIanA4cXb5RT4T
	 fdnSELCoa5kMZVelBw8tIRFBu+9EhWS/rUg6ZEMpBJ99/QG2QZ2pVCCS9nVikkmvqOeYf
	 c1WpX2OA/BP/8MykaX0kUzsKumfheZwkS4dNnj8hXZv+AwLtXxFXqOdkZ+/ApXBk85A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796298149;
	bh=zGms61yBCu+ViLZ+ymjQhtghtxe+t0IHyQ0NidPBZHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OR2rQ1gn1kC0zrHhC4jS5qA432IfW0TQPRhNPl/72/v2ST9ubij1g4uHKln+PlMdE
	 IfQd1usVu7DALXIi+2A2WtLx8/dcUn/D68selZPYzfRrsT1KIS//R2pZ03dZXo2V0M
	 PLmgz3mucyufLTimjwI5wHrgN66C+Wra0KGRStoWbpIDuhHS5yz7RGj5L0y5UNWKfS
	 M5zGlDyU6xNxQ+dKeqT+RLL7WBwVnWBcBj5j6yfiBylSjb6XTKygdpafC1vVwXv7MG
	 zMkNjoLXMBCv8OtY/JI2Sh2aaNj393R6+Z6zj+5gCTHwqtta/iNtcDM5cF0jbZZcMI
	 Pu9ml7nQN/fIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7AA35864DE;
	Thu,  3 Dec 2026 11:42:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 29BC72C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:42:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1061740A50
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:42:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YleCT8wFJ8YV for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 11:42:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7801240A22
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=manikanta.mylavarapu@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWiW6qUK; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=I4T42Tom
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7801240A22
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:42:26 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AGSlY1874401
 for <u-boot@lists.u-boot-project.org>; Thu, 3 Dec 2026 11:42:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=zGms61yBCu+
 ViLZ+ymjQhtghtxe+t0IHyQ0NidPBZHA=; b=iWiW6qUKVcuLaCJFPlRO8Jb5Crl
 bE4EmdGoHG1vQoCgUt+tGO2bmqFl3e+TaEz3unPGeJgGdczQkgkzatMRth5ti4t5
 McRxbqtJq5GBT3TnZWrT/VluGJL+dMNDUBWZ28QKVsDPM+MKigj9tlpPC0ZXKLAJ
 19oQSqSMRIgqDMATZyWx1BVKPTqAhw2vJ4hicsXvtWWEAsSGl+VfqyTVaifMAPTQ
 yaO9Xwn7qkH1xOd7PsTWwA44yEAFaiUhUwIA4ixIRhG0yqX9XLOrOGHd7xjk4Jzn
 qDvAYYqEtjMeAFP+tBrL92DetyVitaFwZrZAvl1AJZcMyvt2ptUEcWgiEnA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f298cb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 11:42:26 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1383723dfddso2584044c88.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 03:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796298145; x=1796902945;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zGms61yBCu+ViLZ+ymjQhtghtxe+t0IHyQ0NidPBZHA=;
 b=I4T42TomfEb2rv70AjfZ1UQWz2erengHJNSYb+XAbtnXbN/mbuh+nnEWO/SV6TtvRt
 VMXzTMd0bPFkfHiYeAvH3H4G2kKLQn8j7EaTMq09ig6yDqJRB2wk/xbfty7rD7SlIWhf
 EQH7MEhZQlYGUZrYmRpqU1mIuzTbqP0OF0v2NJ7v13ipkPD2CnaShF39hr4LmM+K/UBA
 2AbPYd+BRKUd4SzD7N6k3asKQc2xRhwf8NHotvBU4gfWjD33hNcGSOEocv8qtdB8GOot
 kfkIt2+Tf55x1NaOZ5fBfapgbZYu02ukwlhLFh4CuJEHniXEkcdGDzAbyasBoJHKCJ+U
 +p+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796298145; x=1796902945;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zGms61yBCu+ViLZ+ymjQhtghtxe+t0IHyQ0NidPBZHA=;
 b=D7gSLehdwpXzOevfzNVIajiufOWZEOePNSubWB1GkGtckbKf84OCRkMGlWU/3jYya4
 Xce5dBrFYHjlOeGzTKRPjTp0mG0yQDDQFSQCVxY+wF5wX7p3feVVazv43VrvrCIpoi6+
 DS9TFnh4nDojvqVDnWXvV/zV2HV/zvfzNRJm2MQMETc8HMDh7reTJXfzejt9IKOu2moV
 H9604uT1KDffpoNAln9eUK1TgHtccWahfW9VEM02Lt/y5vBfc853nBnf2gfu2DIAodef
 awIuBk+c++OqeNRYXp0Vtq892xPIkvrYD4olmvow3sv6frx/Hx3iVzzQzEbHgrZLzdCK
 BnOw==
X-Forwarded-Encrypted: i=1;
 AL+hErHZpFDiF/SV2yHGMviTLWcAclIa7JscSc98l3zKU6qXo3IzuOuEtD3P74Ho88Uf/7XbJFzJiOQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8D/KSVzE1rXnVusVSH2Dzn29YhekeILQLc9HhwW2tewiS4Q+Y9
 CTudp4+RdHDSXHGXDg2lJLOEQCSRdXYP1u5zQL1A1hYA3YE6sUydrwhQtpWhGwovx6Z7P4Lghua
 WxK4VwB4ufiNEH+ean1hLdLMPLGE/4Au1kRzu9FgwGZT4CeAVw0DlcoEfFeclg/6uVGB4dLA=
X-Gm-Gg: AZFdTZdV7ZcjJjN1ctaqSF/AbxK175kr2GzsGcqpuJKUxc3Nu18cJMmUPmK/wZWV5ta
 yAlxnM+4gxqSNwjiryxV/s70p7lsAEHM6jkjUnoaVj0R3OZ+QTJxqPxdqU/E+i99vg710YUO5A9
 ibu4H4QoUu5uEbBesXluNTKxWHcp8Lutqrsf+8U5rP8inWKmGU5N7F9Vie4iCyPMq2fdxQp3fO5
 A6XMoFVAFgYlUEYQSkN+SJxUY3SdxS8ffBipIb2LBraY7o8puJsyrnomMbeQpZ7TNUIEqcyGEEu
 yzOV7LPLvhMmA+WxmXNgcoUM4NC3KII5XnBJB7O1k7aAQSpF6RINW0rk4BYAhpAy1FNN6ShVGBy
 5vseh/HsWwKzy/FG9fMfHwEoffj9bkTSkY+Niz6/A4zx7oPhLqjp8dxfnWiEqWfRBeeXJ4F90n7
 GM
X-Received: by 2002:a05:7022:b145:20b0:1b5:d269:285e with SMTP id
 a92af1059eb24-1b5d2692991mr424486c88.19.1796298145515; 
 Thu, 03 Dec 2026 03:42:25 -0800 (PST)
X-Received: by 2002:a05:7022:b145:20b0:1b5:d269:285e with SMTP id
 a92af1059eb24-1b5d2692991mr424456c88.19.1796298145020; 
 Thu, 03 Dec 2026 03:42:25 -0800 (PST)
Received: from hu-mmanikan-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5569bffd2sm94823617c88.0.2026.12.03.03.42.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:42:24 -0800 (PST)
From: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
X-Google-Original-From: Manikanta Mylavarapu <mmanikan@qti.qualcomm.com>
To: varadarajan.narayanan@oss.qualcomm.com, casey.connolly@linaro.org,
 neil.armstrong@linaro.org, sumit.garg@kernel.org, trini@konsulko.com,
 jerome.forissier@arm.com, balaji.selvanathan@oss.qualcomm.com,
 aswin.murugan@oss.qualcomm.com, manikanta.mylavarapu@oss.qualcomm.com,
 pranav.vinaytilak@amd.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Cc: kelam@qti.qualcomm.com, gpotnuru@qti.qualcomm.com
Subject: [PATCH RFC 1/2] net: phy: support 2.5Gbps in phy_set_supported()
Date: Thu,  3 Dec 2026 17:12:00 +0530
Message-Id: <20261203114201.1036729-2-mmanikan@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203114201.1036729-1-mmanikan@qti.qualcomm.com>
References: <20261203114201.1036729-1-mmanikan@qti.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX26cd8EqmaEBe
 R+T5rgUNEdHMrOMTZJrSDU8fqcX8m4QHvuF5g4cl/ENaxiOEL2xSKSoZ75SNiUdNjejQrLUJUR6
 g5MgPW/shpGRC+RIYZ+qWu56XJsvG+YlW6PRbfqruLHIIbQJHxnQxmuSv6Ul913oQ5fcaHiIKKi
 XQR7MnEnaMFOO17JSm9H9k/vIPMLDFKTYWEwv1EVDxwkheGDjJnGFL9kT1uPYzDKA2mbDEoydpa
 iSFwCw8uZ9X4kx+vBSLMjjKltJij0EVZPsXb3zSSpqQKpbUk+ZP5IWsoEJ4JYyk/tCkQucsEJHa
 bL/Gt2SA5diAC9uERJdIfAqaudSBw+/p5fY2DCUHcQpWJqWXAPf6+t4xfqRahRLLZ03SRNXhLAT
 rpW0YfW9bSVXzGkTafr8dM91zVUBQleQLSdc4QQzpg6NzafVad7rsNzk6H3d/Etmd1RT8blMyfZ
 rSdmrptTxoIIU3UuN0w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX3/h5oR6Biodz
 +jtO4iNQ2Dfj5OwIMQ44OG68Iuj/niRRoQtdv2O88CW3JV3awPhsC5hVJOkL5Ad5Vd5Rm0x2nH8
 XQDoE4rujKqz4aWj6wj9KLr9RQoTILk=
X-Proofpoint-ORIG-GUID: w_E8HNk0NIBHj3zCSksOfnMkosy_ZXAZ
X-Proofpoint-GUID: w_E8HNk0NIBHj3zCSksOfnMkosy_ZXAZ
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b1155a2 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=KT4-tJUerBf9nEQMOS4A:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030046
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

From: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>

QCA8081 supports 2.5Gbps operation, but phy_set_supported()
currently rejects SPEED_2500 and returns -ENOTSUPP.

Allow SPEED_2500 and include 2500BASE-X full-duplex in the
supported capability mask before falling through to lower
speeds.

Signed-off-by: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
---
 drivers/net/phy/phy.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index cb4fba93391..3ab1d8f2181 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -476,6 +476,9 @@ int phy_set_supported(struct phy_device *phydev, u32 max_speed)
 	switch (max_speed) {
 	default:
 		return -ENOTSUPP;
+	case SPEED_2500:
+		phydev->supported |= SUPPORTED_2500baseX_Full;
+		/* fall through */
 	case SPEED_1000:
 		phydev->supported |= PHY_1000BT_FEATURES;
 		/* fall through */
-- 
2.34.1

