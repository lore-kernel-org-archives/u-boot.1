Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121A1606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 17:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zVbytNnQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mnvh0tfQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F8iDPQE7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E10DE40B74;
	Wed, 23 Dec 2026 17:57:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6PngP3KpXj8x; Wed, 23 Dec 2026 17:57:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4011740B7D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798048640;
	b=bguiEmwi0d1+KMz/uebHB9muq/EWE5Ss7gZ/m0M3NbkW+twHBOArODh4XdwOYxVn9B4o
	 Mzg1xJAjMYMzrLXGg5fpXRtOuM+2hogwnbdsJYd090MyfLVy13Z3X4F7RczvsctISDAip
	 j27rjvm7BMUsiebXOVzCu+luVaY0ZZFdL72v58kRKHaPYg+cXVb3TrVh2XtTeeaPIHdXM
	 xscM42RL7EQ22fSeLYe3NzYdWVgordt6NIOvCPFrIhFp6ZyLheD/AVK14Vq3rOWmmU3Q/
	 WOMcUhHmfGpTWWM8RKtsTBvqavPQpnHy/c2tjwIlW0rtppIjUcLiU/XdBoDXBg1b8BQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798048640;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rOayvbi51Fwf1apNsH6vZooOBUQP8WbQjo2Z/7MZ4PU=;
	b=ZDVk//8LdOFT9Rb+q+ea7CJxIIuKFFvGquNrL374adcJUI6xnTjhlskAFZmnQ0aANzrB
	 aR/zd8fxwwZfpBwpk5UmgD4dHm6jcXppmSPfXsSUr7MY0xua8kYrAKLzRoSD4Iwbha4+h
	 4drZr7V5ifwhJtAB4QWbC3hlwR0ub+6DsxnjwwWDF/ZqGmA4dj8I2CzNi63Q42oo5lctu
	 gDjpejqgvxemhliHYVmx3P2XgVfKUpfu4V7fwBSw/NWzDC4rjruGTlCgZIsTTFBrhlWS0
	 NXupNXPluwaBa1M3UFVtPtkv2PBMdrGGlNJSpTyXwz3Uk64FXDMoaK0pqr60/+95zuw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798048640;
	bh=rOayvbi51Fwf1apNsH6vZooOBUQP8WbQjo2Z/7MZ4PU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zVbytNnQ7AK8/Tlvui5D5L+lOf/FAxQIgUvAUXw/5RRfZI2BQG4s/jA9rr3Bj05eq
	 ofwUWMJq1PQ9HUz8NF/2oDMYT5l+o/dnXZ/CMfJFnhqjPDld7eP3RKCwY9tcC3cTlJ
	 LLXTMCd/mp30sRGH0IqpY64o+ivdHJ5eA4PmYLO+/jvk0qArNLp81dr7Ics9fdtMlA
	 lV5dFOTS4aFQWO2FUs/QIl7vz6zezH14VzGVYpd5DHQgQBnzpdrlCPnWix26HwOQgI
	 oaZgTmoqplQ69DQ9XN5g2uasRGvdftTo/0ekLap49AOjXNyzpp6EmmzG6CW0NCSmma
	 CIAt4kuZKOdeA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4011740B7D;
	Wed, 23 Dec 2026 17:57:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D06381A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C1D5160AD6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L4_VLbezN6yt for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 17:57:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C8CB660B29
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=mnvh0tfQ; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=F8iDPQE7
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C8CB660B29
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:16 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNFppcv2090938
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=rOayvbi51Fw
 f1apNsH6vZooOBUQP8WbQjo2Z/7MZ4PU=; b=mnvh0tfQz89uKSIM6rlMGgH8zZU
 DVjpNvTiAmvkvkq5MC7ahtLWBZNU5hzqYESyvo40vbYA7kTyoQ75JC2UowKKaSob
 WCylOe6oRkmwv0+rwOZPsef8kkkypH3O/AS/i2Ehvmadnw1dIJa69ZrK1exvg0HS
 24sFknDe2LhiTxIKs6jTI8Irmsek06HLC47EnlUkxDUmsIaNOtr8Pc9W94Ak1NO3
 9qScg46EmNMpco1DIYlmL6gX8LHkrIxEGMxCpbYk2eR9kHfsJ3A1NSGUgA5ETjN4
 3vpB0udqIStaTjV09AC+L6oZE42uFKMv5B08yUy6yLfalVILhkqjkmA/ZGA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1t8hv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:57:15 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38aa164ef9bso6040840eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 09:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798048635; x=1798653435;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rOayvbi51Fwf1apNsH6vZooOBUQP8WbQjo2Z/7MZ4PU=;
 b=F8iDPQE7oU5rhVVzr/+hOA2pwA6WmfMoxd1dJiMDhOAgSfaqYXVt7mRvXWStMj32mf
 /ldL509dQjEXEqHK+Y51GGcVzzZak5Tb6x/hm5j5gJxe7LS5bZYXak6hBJd81ZpIiR8j
 omC2DkuCP7qA8SmhdbGIBtd5LfVqgQKpKOAcydmcrfdRONa/iexWEb/HTMM4vO9KZm/V
 e97AEDvdPLlGoogbEikpQQFSEsRKWuj1zr9W/u3JMO1XmQKJLAR/0HofqBzXX3aQALD5
 hSIfjGUcE6QiNZK6+fTxvnoK25LDsCCu93keeOL6zFGr4ovc8mgXt5gSwPiRKDvAfAEE
 s6og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798048635; x=1798653435;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rOayvbi51Fwf1apNsH6vZooOBUQP8WbQjo2Z/7MZ4PU=;
 b=HBRGAduy4d0N9MkZfTLjVIF974cKBkSIKANbtgiqdfEarAstfdQXJ/ByS47uFRcwtz
 67j/4mCXUw8d2F4c5dkK7S3QRvi6KKuF0QXu05D/25lABTyeU1Dt2koB7pjfPWOFX3gd
 atxecq2iPS3fwZZd2k5MuTQBTwalk28QAdrhsoju+rQDaXJWiJXi7Bgrm5l24TFW2aKj
 xU9uJp9IOWcFAuI0HNlxAa2RXDkuX9qk7eIAnd1en57T3wsMb3DheRqDiazwakJp4jbc
 sGYRSYx/14fAyOG3vqmLxTyEfV6fLvCB0eKRGADLAkBuqWarzgmmesOIa5t9tvRDZ/VU
 TXsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFESjw9j0LdPfK7RUnj1Vzx/J156JoodXkiEjTg2reLrCjJxRPnUer8KKsOE3MiHWK2SZt+Nv0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF5oaMPl93k9zbUIs0Ml2MUq/300YOQvh8//b/MzhzNRzkT7Wrr
 ZmDoUP6hNtbWE1n7ffhGAvkaQr1Y7WMutbvoLUd56HGsUrKH+Eg58UfwAibvfL4/zvlITF6suHO
 Gc5wBHqJdcCNoevJlyKKsK1GONHRfcQdNWCPL+fSpTP62dmm9xYQI9A391QCFLKDnuGsV5bM=
X-Gm-Gg: AZFdTZdU9SlyvZIcWxjAX8lzu9KMlwcZszfkV1A4W7IjTsCL/Cqv45v78RHYhEtMFvP
 rndYU+GkHX6+I9byfle3RN3IWJfq/l7eMsCtOU1+JywaK1Sroz+EIGkf3JTFnMWy0ACKBtBkJlP
 I/zO6d+XhF4tvlyGR0zJL6Qe3DYCPu2JBJZwUX5f16gxZ1t1h8pUGlFtj4J8nbDImR/W1MQZC9w
 MMR9AHQLvR2deppYP0zZzve4/r1EyTKd9NASk+aAHcv/2MNeVKmRczLcYUqJ4wcj7MvlHO53979
 J0hNqtunE2ptfI63wqMGVDJg1sr3E2K7dJBDav5DNAz8KBfcklR2qivUXMHZEy5UGH5pyBWFAYy
 pcZPNuoAytEYEDft9J3KR7U1in9AnFH3JaoCf9j8Jeh6wWK49I41YmUMw0HOmrwtBdLyXvMojw9
 NrX9ufjm+RfUN2gcuUSwoVwUz54thq1cooct2shMvNt5CAQjocMBVpgftn2egMQxqL8k3faVIlw
 OHh68M=
X-Received: by 2002:a05:7300:4305:b0:38d:ae9:2fc7 with SMTP id
 5a478bee46e88-38d0ae936fcmr4053154eec.10.1798048634676; 
 Wed, 23 Dec 2026 09:57:14 -0800 (PST)
X-Received: by 2002:a05:7300:4305:b0:38d:ae9:2fc7 with SMTP id
 5a478bee46e88-38d0ae936fcmr4053116eec.10.1798048634133; 
 Wed, 23 Dec 2026 09:57:14 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38acc1ebbedsm22532321eec.2.2026.12.23.09.57.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 09:57:13 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 aswin.murugan@oss.qualcomm.com, lukma@nabladev.com,
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com,
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 william.bright@imd-tec.com, nikroks@mainlining.org, jbx6244@gmail.com,
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
Cc: Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: [PATCH v8 8/9] configs: qcom: add debug UART config fragment for
 shikra-evk
Date: Wed, 23 Dec 2026 23:25:41 +0530
Message-Id: <20261223175542.2916764-9-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223175542.2916764-1-aswin.murugan@oss.qualcomm.com>
References: <20261223175542.2916764-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 0Ry5m0XU35U_ZIr3S30mbXZKYyHa_TvF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX8/NwR6sEpK9a
 TVr2YYK1SvpbSHOCFhcBVCBwsAQj7Bu3JyCkhkdFLIFcs+S8KF3YEZxReLqIzNTm4Gck8PZH7NP
 O8zYzFPW080I+pWApZf2/if6DGFiYWg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX8SUKkxqM7Dh+
 wHm3WWBq/TIby4jQk+HyFvcRIMyJCNG6c1TNlwF9Zr17T4VxDIycSO8F2hYAi6KBXpkMhWWrl1B
 efUhKW5KojSM6iUzb3zCSuiYhXASEGL4QnNeuhozFwQsynpo1hrbpSzwZwV/YwG00TkL0NaCCx1
 TccoyGm4Z8PStZBkcffO9k7TKoQQa1BLWFZivUFvLPVgqJ+cMZD7N0NrP2SNye5JjyB5ncKYC0w
 HvcHLZFK2H/IRz4rz8XMBqxV0Ltj+IQyKQlKn145e8RMsvwoSd4LRP+puqJ86T9vIbMiqriWkIC
 x/1WvnmAMZFs7VcH9UqAQK/iovAPyA9qbBpp61R79RV10Ujqc1A1Snzn+7QBVsjz/jE/Sxum3il
 PhOP8tBEJndgwuWTDnEJGuGrxuRXyrbDFAmbTqlOwAS77FKOgO+A5v9HFKgeu3ILO2TuwD57brL
 CGaQjzrPyvsOziQDiiA==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2c0b7b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=3Z-LdhOq5Ikn1NNAXfgA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: 0Ry5m0XU35U_ZIr3S30mbXZKYyHa_TvF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230069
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

Enable early debug UART support for Shikra

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 board/qualcomm/debug-shikra-evk.config | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 board/qualcomm/debug-shikra-evk.config

diff --git a/board/qualcomm/debug-shikra-evk.config b/board/qualcomm/debug-shikra-evk.config
new file mode 100644
index 00000000000..034ab3249cd
--- /dev/null
+++ b/board/qualcomm/debug-shikra-evk.config
@@ -0,0 +1,5 @@
+CONFIG_DEBUG_UART=y
+CONFIG_DEBUG_UART_ANNOUNCE=y
+CONFIG_DEBUG_UART_BASE=0x4a80000
+CONFIG_DEBUG_UART_CLOCK=14745600
+CONFIG_DEBUG_UART_MSM_GENI=y
-- 
2.34.1

