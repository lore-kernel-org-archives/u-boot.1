Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6640606A322
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 12:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aOR6vrbf;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dKM6zSKK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IIcgwG4L
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B456C810F2;
	Mon,  7 Dec 2026 12:03:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wtwnD27TsxWX; Mon,  7 Dec 2026 12:03:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 09011810BF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796644991;
	b=Hy6O9BAThtEjaf5St/aJA0RPGV5fwRsr1faUQpd458XvX2FaWo04hEEh0zFT0g9DvfOL
	 mt8GwAtBEP2U/rlqfsQo74+cqNTLOufYE/b8kz3nd1nR2rSdNTpQxDO+qL4EDteTJkmvu
	 tiL/S4Ur5HSFI4anquG55MOheXdUoJ3uYrDsE3RgEHIwNx+k9rlqL3XJiGlB9Y0h8djll
	 apZ2NshMFJ1BIiru/VL4q5T5g7o1tUMj21QUSanSm08nZpYOIH8FlzL0A6idJR1bfE6Ue
	 qOzP5SI1Plbk2jJNsFV+hYemQSVan0VYMqQ164QFS+uL5q3+AiOR4OAzzkEs83FckGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796644991;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=bYRQxre5Cy0l3nj6KFSMbIXdezFNPHLn9OHEhtrLhuA=;
	b=ms2bsUH70OrsMDfCxjt2mteLz5mOR7Ug+RhDwpyloCPNBREOAGIQbXAVoBEH6vbav+ZE
	 i1A7If5GGZuIFG8Woe5vzJfWyeEG94oyJ9fl3ylITltJqAoC9SXhq/4/TNBgZsK3OiKQs
	 OhX73t55D6CSHl7rh4zoFB1bwPpEUKULejbCWjBEExhvcNPl3wzO90p+g6HkGJsxDqo+d
	 m+wey+/iS7HeZ5nQka0bSrtm+Zy3gggDm4HGyztbusHWWkELlQTHK/Q75Yww7ncj7GEUS
	 H6vZP0czCLA7NBJo2nQi7piY9BJU1ebvLvQpof+x3FcbkQBBFfei7lLmftVN2SfbTmg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796644991;
	bh=bYRQxre5Cy0l3nj6KFSMbIXdezFNPHLn9OHEhtrLhuA=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aOR6vrbfLGI7Wz3TIVWW/h5AMat+N740rv1/kQgiRRHik0Tz7xmUMOiBzNhLjzU11
	 8isLyyrzVHjC9IdyoF5/xH6AyrMUu7Ip5uTN6gae5QyiLygao5pgghvnZ0XZz0hkti
	 zS5WbtupfkuJdYYmSwc6JFnuJYrKs1e+n0+iEOhC4rcrno3ZZ9LXtlkBHgt2eVjMHw
	 zekgRn6m5fnBiu3a3MFfeL3uwL9vBvv4rYWHt53DX7UvxE4eKfSJCQwAXMzwg9KxOq
	 anGoVRbK60PWkqINqgiuOHoTTE4Avtq9IkDAuyPR+xi1hCH9b88Cfnqco/SH0RGQSr
	 NlhqJ67+lNJsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 09011810BF;
	Mon,  7 Dec 2026 12:03:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D3C32FF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:03:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 32FEE406A5
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:03:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8qI_xzpRyZUu for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 12:03:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 13F2A406D8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=dKM6zSKK; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=IIcgwG4L
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 13F2A406D8
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 12:03:08 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQF0D3347631
 for <u-boot@lists.u-boot-project.org>; Mon, 7 Dec 2026 12:03:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=bYRQxre5Cy0
 l3nj6KFSMbIXdezFNPHLn9OHEhtrLhuA=; b=dKM6zSKK58YbU9R/DMdPthRdoLG
 QKDbLdAREQDFyVMcflEZ9WSQyFP0sdP1Ps24a0dYeL3lvS3nqoW7uYDZ9d+XEMsp
 96rFanl9ghILWfstekH9tcX4cpoo3+tduCCryHcMfCfOihXnRHg9iQFvL7L/mCCh
 AzZ3ghD/DASAb2GOpnDIx7NMoFZTT58bjuf26IWgrKtqxIV6+YkLr0QbUAVsF8hv
 xfFrL3SlG4VqfeSMRmKs9XPwdG8mqzXfiFcKh0RrsE6zM1gvUj88AtDN76ZQPasp
 95Z8uqETDB2iStlcAT0xnp2l5f2AzGokNda03/FQqJCbgMb+OqmvfTWTvfg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk577f4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:03:08 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso4284002eec.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 04:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796644988; x=1797249788;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bYRQxre5Cy0l3nj6KFSMbIXdezFNPHLn9OHEhtrLhuA=;
 b=IIcgwG4LKbBJMPTeAYDfdyQQgFdBrvaDr8t+l3bWw1qRDqYi0QEX8Ok+7Y3XFcPt72
 ifrFJPkVxauddPGS5Yp3OGhhLYLyIKcRz5YolJajxDPRGJ9DLPvccqVkPv3CzbBwO9oV
 nz6yRx/3J+krlgXkSuwcEDCKhCz7pf7VSIQv5m+jigSGhQ7LmR8+/wHwsxGZurFqh5QB
 QgnEklu1xoAshX4sE9kD+SlAwy4M+PLVyFWUaV63Xc8HWt/f8owGPZk7XYuH3PtqXhJl
 5hLBVLMGHu5rMLkVodLGFLgYjzq3ZOmdXiL5hgyYIJQdBmMtG5b2lqRsa9IJJ72PxbKf
 e1Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796644988; x=1797249788;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bYRQxre5Cy0l3nj6KFSMbIXdezFNPHLn9OHEhtrLhuA=;
 b=M8SZCA/c/4wKzjXq+G/R42clQD2O6m074ZXO2xSovBH443gmhc2gHrTiTCiPgGxGH8
 0G2PI02JPjwN28OTQVdp12r9fBO+8HVhCMUqLxC/gznSsrIEoHY3F1n7cIYAMLS8KAPl
 9dCLGtjbhSPUfgaEO0yBDJAzVpBd0X8FCIdZq1J+40m7f39JjpmmU8l/2eWsaG3ihyP+
 JTl5PiT8RUmUmf1xvbnBykz3488Lyrn0hxSPG8pCojJnFO7pUlh8TjmRQ4VB/YUGvKyh
 G+62Hz16v7pVNiNwNEo1TGtKkkx4ukKZ7rHW+PThjSn4hywlFWoCz3eMCIjPV+vb9GXB
 16Xg==
X-Forwarded-Encrypted: i=1;
 AL+hErFws8wKH2lKLZqU7EzOSC4XhGlUgode4dqPVi2CFg+VP2fwX9G5Ybzgy9f9eQwgPhIEAwk6CqE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHfT//3cZvJ2fFt28xQrLWxOnb4de6Pm7uwGX63CdjysrGR7M1g
 hVt8ITzCGFsnPfuX7gpuEOriLQwBvaKhDXyWBJeVOLTjcnh9CmBLIPwulZoTYKkVGJGkqeDEAQA
 9K0HgjmW1S5lkF3M5bYLlR2SNLMq1vHXig3VlFcq+5CBhbcWMkOFSpLKZGQMiyWTcA/3v6rzhky
 43diU=
X-Gm-Gg: AZFdTZdwN67MxZDYDQE3rUrzsvciSERQ5wyWCt1PX86cJisf/kA4ouzTIHtBTBLrcnu
 9qCbmVwsB5d2DOXHNmq1uTNQUBOtnC0+pyBVB7I1oyPhvO+7WVU0p1Xy4QVnsMOO4g9L4A00mnh
 bi0SNozO1F32JBVj6nq9V9ed875Qh8bmeiL5jpdXJUJ30GXmGfXaaxS8uM8POn0OVaAGxYwrT+b
 xCUiQ4UUiKvsXO8/CioOwyBNZ3lboRN3adXir34qq+BtV2XPVnJTDFob0GdZCc0p6bXpepsIVPd
 d/ys1la/8nafpGXDG7Sbe1s+S4an4Iuu7CnjjvRTaqUhtLDtEvZDM4ustBxo46C4gzqDIPtCJdV
 Dkh9XaJ8i7dwOfma2vTa9Ed8Oc0Qy9WiW8UEAkqnBj5cYC/CLGC4i4bXasPqZsPtt2wl7GqEEYv
 tFbya4mpI6W+Zr0+pUbwzxKepFD7vE33oM1cD4g3Y+nXpzK//VAbY/iThwvZUy+tERDFs=
X-Received: by 2002:a05:7300:66c7:b0:386:a16d:1bce with SMTP id
 5a478bee46e88-3875220f8ebmr10128855eec.36.1796644987070; 
 Mon, 07 Dec 2026 04:03:07 -0800 (PST)
X-Received: by 2002:a05:7300:66c7:b0:386:a16d:1bce with SMTP id
 5a478bee46e88-3875220f8ebmr10128797eec.36.1796644986334; 
 Mon, 07 Dec 2026 04:03:06 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875222ff7fsm45542416eec.25.2026.12.07.04.03.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 04:03:05 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 aswin.murugan@oss.qualcomm.com, lukma@nabladev.com,
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com,
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 nikroks@mainlining.org, jbx6244@gmail.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v7 6/9] tools: qcom: mkmbn: add Shikra board mappings
Date: Mon,  7 Dec 2026 17:32:23 +0530
Message-Id: <20261207120226.3658324-7-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX4NHPhH1+0wV1
 tSGyMzbxkDmeOqpph+lJuc7ycNULj+3JowzSK0KHCaYb0HDSIw+bAzRwJ5GDZM2R+qWt6H6XO4N
 h8Yl/llSmjtYLb8ayMtShOF6TVdY5a4=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b16a07c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=1LA7DHwFGBrveulqWMoA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: bYFWzxQrFJDd-_4aC3kUGpXaN6T4UuL6
X-Proofpoint-ORIG-GUID: bYFWzxQrFJDd-_4aC3kUGpXaN6T4UuL6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNyBTYWx0ZWRfX3xxURfWRKSpe
 C8+DorOkxjPtocWY7QlH9YcKYs4jKp9UGvJL4QuSdLkZVsYiC9CnkwdTGYSXedu9ca+N3KXkQdN
 NsbiBniTFH7XjgQ9JeGzsGlQYc97qAsUv0Hr3YiNYy9Gl6Q7h65Rs5aXo3EkKVQ38z0JiJw/nOt
 7Eg/SVvZr6/njbWIyfcd5H/cAS+Et4IP+bl4kwFoGRvMA+zv7TCbvmSisiiGbbYYPnVu5PaAlDy
 2GN/fO7yH/Pre9xR/sbz2NeyfCUjjaGn/+NfBz/SyJx6oVlqnpWELXAdHo4ZvIP+5EXWCth5FtE
 Dl9Q2/KF17TMzvIivwmnLYgHQtdHBZikZGRn/5CiyueJCA4Zrmtk8+d2mgYejnXqKTG18i9z7y4
 0N+3PWaN40pShfgi4t6JTCuRd1jWxMFaRnrynRB4cpvMXuyZ7qRG7ggHz2y+MZHoJCtYib6KQtj
 rSuLeAA/mA8Y5D1dcZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070037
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

Add mkmbn entries for the Shikra platform using both the board-specific
compatible string ("qcom,shikra-iqs-evk") and the generic platform
compatible string ("qcom,shikra").

Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 tools/qcom/mkmbn/mkmbn.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/qcom/mkmbn/mkmbn.py b/tools/qcom/mkmbn/mkmbn.py
index e4484b539b0..704011ed27a 100755
--- a/tools/qcom/mkmbn/mkmbn.py
+++ b/tools/qcom/mkmbn/mkmbn.py
@@ -76,6 +76,7 @@ boards: dict[bytes, MbnData] = {
     b"qcom,qcs9100-ride-r3\0": MbnData(0xAF000000, 6, SwId.uefi),  # Dragonwing IQ9
     b"qcom,qcs8300-ride\0": MbnData(0xAF000000, 6, SwId.uefi),  # Dragonwing IQ8
     b"qcom,qcs615-ride\0": MbnData(0x9FC00000, 6, SwId.uefi),  # Dragonwing IQ6
+    b"qcom,shikra-iqs-evk\0": MbnData(0x9F400000, 6, SwId.uefi),  # Dragonwing IQ2
     # Fallback/generic matches since most boards for a platform will
     # use the same load address
     b"qcom,qcm6490\0": MbnData(0x9FC00000, 6, SwId.uefi),  # rb3gen2, rubikpi3
@@ -87,6 +88,7 @@ boards: dict[bytes, MbnData] = {
     b"qcom,qcs615\0": MbnData(0x9FC00000, 6, SwId.uefi),  # Dragonwing IQ6
     b"qcom,ipq5424\0": MbnData(0x8a380000, 6, SwId.aboot),
     b"qcom,ipq9574\0": MbnData(0x4A240000, 6, SwId.aboot),
+    b"qcom,shikra\0": MbnData(0x9F400000, 6, SwId.uefi),  # Dragonwing IQ2
 
     # msm8916/apq8016 has an "aboot" partition but the process is the same
     # They use header version 3.
-- 
2.34.1

