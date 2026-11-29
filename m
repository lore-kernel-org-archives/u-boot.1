Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2371606A320
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=1KOn5ZNd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aY1EG40m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JoWbqD9r
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 795C0606B0;
	Mon, 30 Nov 2026 07:18:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZOKRm4tRm43z; Mon, 30 Nov 2026 07:18:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9893360698
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023082;
	b=F1OwOvi0uEcEXOanzzEeqomFI5hvuwZdceqGxZTV6kq75XNRvOzMz9NYWn31ty5fD9ui
	 wN/NjakiGza41yHjnP5M3lL3KMWSoRiUQiOmUG+QwOI40W9SBBCMMLTe6+8SKYntLgRgT
	 cw3A5ERzdL5oXFpDoqFxo1ebPbc+WVurJ43m9xiSbH/5aq0Gr18pjlGiD7/hEShWzXtU2
	 dyMf5JhHcbWXEn4f3O5gLxdPutnFGEgYodIUw5LKv7Cy8zTBl9e4Z4nx8Zh2D1PiFuRSA
	 iq5S6TtEVYAL8O5DeJpjm6LxPou49UtPUVJ9bpBfjDBR0NtS/CI2GxgWc4ZnrwjYH+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023082;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gViRh9W5pVz75i07rss5d4h/XtxkYjZd05OE8K4jAps=;
	b=mwQGfXkyy2qkPZOqY63UPz6D6g7NRHMZKLUZzltFBDpQA5S0jbD+eZT0n60/TRTZKbrf
	 n22mCVX7+/JzGIHaxXIEcjSlbURTIHnjQEbVUxxNQOElNLS8OukLcG6gVvztFL6LWfVif
	 6pAY08v5YidNWAspg3LUz/mIqivUliHYBR4xiSwPc14K3uXbDd9Nr3IUANrCUg33toAzF
	 3CO9ZiQqGG+Qhxky33zSujVOJgcFTu2p8jtcAatDbh6tndX5uGkKNgWhzOPCQ8c3jDZn1
	 D7zQT+hCp6l6PCG7kjIn3MSe/V/y/1f3CnFKOxCSzrmMnbOjRLCRybc0ZW5jQjJ7ZVA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023082;
	bh=gViRh9W5pVz75i07rss5d4h/XtxkYjZd05OE8K4jAps=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=1KOn5ZNdtGhrEWdakKZ2G1jLL8j3hJmiUSnEWYCDXS2l2uWl9dv9txqkketkZk1/i
	 Ogz1qOjs99t7XEj37w8wSMhU7xntU+2iD7M5Bfhew3EceJpnmQkEdCEtswvgnbx6Pf
	 TZX5e9S7ZeCM/bCr6N6N0A8aQhmxw10b8V/kxIX60rtpl156YG8rDBv/7f4hEB7lsj
	 oW10tnXXta4Oe3nRyNIiLQUYMu2RgBBw1f0j5jcSuOqv1kmmlsREvKZCDWvVd6a5jC
	 tebHIM4e1nu4N4p+cpDQYOEWwZJMXoZ5YX5QU5qv9eidPu8/PQmXpoahMjmw5IGKN5
	 cnj+p091DkYzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9893360698;
	Mon, 30 Nov 2026 07:18:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 281563D9
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 19F4E40086
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZvYM9M-fYroK for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 09:09:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CDCBD4007E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=bhaskar.valaboju@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=aY1EG40m; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=JoWbqD9r
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CDCBD4007E
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:43 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AT4IXCK3797614
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 gViRh9W5pVz75i07rss5d4h/XtxkYjZd05OE8K4jAps=; b=aY1EG40mzOue42Re
 CRt6V3C+gXNrTgoD2IulyTWNKhgD8jf9HA3pEOwPxcPYG2u4cTqpi9ouI5ylgCrM
 OMk+0IPtIktnJ/ZESXPeDpSyhNrRhpNH2/CXPVYt9e8fKCU2Gc4D55jJHTLY8nze
 iII9XQJ0apMKVB/vlifRclkR+lainKOwKzFrWSyIDZOpc27T2br8xvy7hVCAazmX
 vSrFj7Vkt3XoeIMfhf7oR8RFQ+WTn7fRMZB5+s7/zMXjT6Nl92Ggv7FcA0g7Ul/W
 3uJ7zsQ4Gs7mVR+1BGK3SZZpljl5080UJ442GcB8f+PWYX1GqCAD8oSYCMk+TXVG
 t2bwug==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnejwa9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:09:42 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-137ec776b84so331648c88.0
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 01:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1795943382; x=1796548182;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gViRh9W5pVz75i07rss5d4h/XtxkYjZd05OE8K4jAps=;
 b=JoWbqD9rtYSq0IZ2NbMylClOGbBnwUk+AvrO3wSaXuF/8EZMHzFSEeWlYrUaOp/Tst
 OGYmsa9YdEi55JuGEKSQhH5sX4FfyzIXehya6YFdOW+E8+rAdlyBVBiXFPyLG3OGW5CV
 OZJKArIfquPvzlfssoeLi7Zt8OvZYi/vjuPiN9HxhwJ4cE6Bil7VQUP9EXhs+xlyqesx
 Uhok4ednKQx2U7g5+s8ZvEhyRX1MSQjR2mIeJgryoTGthRNhYJsDKwADgFn0iRPSQfZi
 FIH8wh06tnP64JdOvSbiif/8drYKZ8mQQnjNsWyrNC5sHShfJ+VfBmfJTel9TFOnRIQt
 UZvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795943382; x=1796548182;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gViRh9W5pVz75i07rss5d4h/XtxkYjZd05OE8K4jAps=;
 b=Q6ceK3iJAQ1LjA/ogIUMd7XflW341zzhGWBn7YNLphsPeD8CZTJUj9WKeCCNTUD6N7
 +tZXJPSCy6KKw7jPVXf9xs08zsYGWKgvABkBrRAqERr2QR+08aAqrruJl8FRjZbpGFUE
 bhRtU0T1YeyPLqx8Rbxsr2NGspow3uHTK/8jRijmM618hlN9nOIisyttZq//NgZqKKfW
 nDy2GKEw2cRVPkbGoomJJOkQYgf59/97zLt6wyvuf2RIlAzjE1Q5oqvS64iC4tp2JrN4
 9DxAD8mLKR3a6OOVFv9JOKW0+fyIM9Xgu7EVCOCjN5/3UUVP/8/p9bItHDd/KD5Q+0o8
 +3sQ==
X-Gm-Message-State: APuU4Z8C4nuYuAq3Iy9IfthP3ldY6Urgz+5ApjR9VlfW23Jq0Zdia1ja
 H7kV2QE8FRDDhimO9UEK2UWFpgaF5LuOe9cXOZJWq7T/A2zQStHNJJB9rQCYhbajNBAKH/EvkaY
 Wk1pg8j9kI9fd4kkeP4kqISF6+lpObMnfpgtd2j59U6aVT1J+Tp2uJzZhzGnMw67voAEiMOw=
X-Gm-Gg: AZFdTZfctYwrnOFmvf4i67H/Ks906hCMAoOACbN0fjz0WTkN4bpk2sfy0tCAvAV/Tsr
 6Ti90FPNEO959DuWx+gDQvDglSgPZCh/L4nuraD5JgfZuzqlxHZLDH3SnMwjs3QecKxWfa3rQZm
 e04i6NOUqnKxrt1oVrkxrO/OufZ9/Tbv6w8LQ+Hv1XHYhmtMTYV9HoXjfubnRuYlrrkePapkAeq
 I2pbfDJC2jlNYREpw+j3jTxv278un7zgXshKQqzdAFWcwOmPbyJBt0ViGsmlZuWm5yNWXPqnUeJ
 Iwks3BMK16YFR3P+fkZ6n6EZ/1ZnO0+Fo5WryObcDuaD6bgIiGz4Z7uygFqbk7BEDnsntLiE7cZ
 MSTvgG7iXf0FFpQatu8aE6Lrc6/omLUTqoJEO/umDD/ZpPAQ+RkDEItP3uIXDn24IupUtcz4+tx
 RjX4shrb6/Cvs=
X-Received: by 2002:a05:701a:cc90:20b0:146:ffa9:2117 with SMTP id
 a92af1059eb24-1b5697a0445mr35865328c88.1.1795943382059; 
 Sun, 29 Nov 2026 01:09:42 -0800 (PST)
X-Received: by 2002:a05:701a:cc90:20b0:146:ffa9:2117 with SMTP id
 a92af1059eb24-1b5697a0445mr35865283c88.1.1795943381484; 
 Sun, 29 Nov 2026 01:09:41 -0800 (PST)
Received: from hu-bhaskarv-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5568592adsm67356910c88.15.2026.11.29.01.09.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 01:09:41 -0800 (PST)
From: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 14:39:06 +0530
Subject: [PATCH 4/4] ufs: qcom: implement MCQ resource configuration for
 UFSHCI 4.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-ufs-mcq-v1-4-1a9552f4993e@oss.qualcomm.com>
References: <20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com>
In-Reply-To: <20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>,
 =?utf-8?q?=C5=81ukasz_Majewski?= <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>,
 Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: sfKDqrkMI0zzmmjw4oVd194sgk0ZBL26
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0bebd6 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=D2WVQ4lT8_v8dPkmZmwA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzNiBTYWx0ZWRfX8Lz5GWFuGxFz
 V/H6a5zuz0SRtR0spbiNx34hZ1zjF9W8Wj72I1+r/bUmJczFbS8PXBzqJHxSA+3e3X0U+6NL1pk
 5ikL0u485dFS8+JDsxLKuHgkpmBOqzc8NHXS2925jeJFjnEUrhhDVQ9y4+wb2bAs0ZI7R6d8EZ4
 b+bsrtlvjtDdxDCxoGs4/1iV1kanrPUIxPP4hl7PSe9bs8wvwTmEwi+lRg+kHpqB+xaCC06pPe7
 ErSurB6NTXgQoMoQfLxUHIfbt/6LSxmesKokq7LXA//lGFD21ZC6Z+AS0YRkntEi+Az3+p+0iGQ
 WbtGbGu92VsDqR5Tshr2yHw8Q6zROfRox5fMyBCcHTsXbR9qA/oHTkfN1nmxkePolJnvRZyf8CP
 kZWgKWURO1lvTfwYgkoqMFf+VbN+gc19tnJRJ3bWGOdTD3c9jvPo3pCFa0QXmLTxSobzcur0Ud/
 CEq/kO8JwRD1Kicfn0Q==
X-Proofpoint-GUID: sfKDqrkMI0zzmmjw4oVd194sgk0ZBL26
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzNiBTYWx0ZWRfX9SPvf/ll/MZy
 zOK5bJrb0aBMEVjd/mW2a/dfbrrlCf9o3U6TA4ZaJ+NKKFmmceJjoXj5sBuYHoY9mcs4Jwz3CY7
 UKj/PwO4b88QaNSQAKzkT78Eke675bM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290036
X-Mailman-Approved-At: Mon, 30 Nov 2026 07:17:35 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement ufs_qcom_mcq_config_resource(), wired into
ufs_qcom_hba_ops.mcq_config_resource, to locate the queue-0 config
bank and its doorbell/interrupt-status register banks for this
Qualcomm UFSHCI 4.0 controller generation.

QCFGPTR (REG_MCQCAP bits 23:16) is a read-only HW capability, but it
is fixed for this controller generation, so it is hardcoded here
rather than read at runtime; the value is confirmed against this
board's own device tree, where the ufs_mem_hc node's "std"/"mcq"
reg-names split is exactly 224 * 0x200 apart. The Operation/Runtime
bank offsets within that region are vendor-specific placement, not
fixed by the UFSHCI spec.

Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
---
 drivers/ufs/ufs-qcom.c | 19 +++++++++++++++++++
 drivers/ufs/ufs-qcom.h | 25 +++++++++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/drivers/ufs/ufs-qcom.c b/drivers/ufs/ufs-qcom.c
index 6357fd82e12..02007e07535 100644
--- a/drivers/ufs/ufs-qcom.c
+++ b/drivers/ufs/ufs-qcom.c
@@ -649,12 +649,31 @@ static int ufs_qcom_device_reset(struct ufs_hba *hba)
 	return 0;
 }
 
+/**
+ * ufs_qcom_mcq_config_resource() - locate the MCQ Operation/Runtime
+ * register banks for this controller generation.
+ *
+ * The UFSHCI spec leaves the physical placement of these banks
+ * implementation-defined; see UFS_QCOM_MCQ_CONFIG_OFFSET in ufs-qcom.h.
+ */
+static int ufs_qcom_mcq_config_resource(struct ufs_hba *hba)
+{
+	hba->mcq_cfg_base = hba->mmio_base + UFS_QCOM_MCQ_CONFIG_OFFSET;
+	hba->mcq_sqd_base = hba->mmio_base + UFS_QCOM_SQD_ADDR_OFFSET;
+	hba->mcq_sqis_base = hba->mmio_base + UFS_QCOM_SQIS_ADDR_OFFSET;
+	hba->mcq_cqd_base = hba->mmio_base + UFS_QCOM_CQD_ADDR_OFFSET;
+	hba->mcq_cqis_base = hba->mmio_base + UFS_QCOM_CQIS_ADDR_OFFSET;
+
+	return 0;
+}
+
 static struct ufs_hba_ops ufs_qcom_hba_ops = {
 	.init			= ufs_qcom_init,
 	.get_max_pwr_mode	= ufs_get_max_pwr_mode,
 	.hce_enable_notify	= ufs_qcom_hce_enable_notify,
 	.link_startup_notify	= ufs_qcom_link_startup_notify,
 	.device_reset		= ufs_qcom_device_reset,
+	.mcq_config_resource	= ufs_qcom_mcq_config_resource,
 };
 
 static int ufs_qcom_probe(struct udevice *dev)
diff --git a/drivers/ufs/ufs-qcom.h b/drivers/ufs/ufs-qcom.h
index 115565db7e9..e428d252339 100644
--- a/drivers/ufs/ufs-qcom.h
+++ b/drivers/ufs/ufs-qcom.h
@@ -107,6 +107,31 @@ enum {
 #define UNIPRO_CORE_CLK_FREQ_201_5_MHZ         202
 #define UNIPRO_CORE_CLK_FREQ_403_MHZ           403
 
+/*
+ * MCQ configuration for this UFSHCI 4.0 controller generation. QCFGPTR
+ * (REG_MCQCAP bits 23:16) is fixed for this controller generation, so it
+ * is hardcoded here rather than read at runtime; the value below is
+ * confirmed against this board's own device tree (ufs_mem_hc's
+ * "std"/"mcq" reg-names split is exactly 224 * 0x200 apart).
+ */
+#define UFS_QCOM_MCQCAP_QCFGPTR		224	/* 0xE0 */
+#define UFS_QCOM_MCQ_CONFIG_OFFSET	(UFS_QCOM_MCQCAP_QCFGPTR * 0x200)	/* 0x1C000 */
+
+/* Operation/Runtime (doorbell + interrupt-status) bank offsets within the
+ * MCQ region - vendor-specific placement, not fixed by the UFSHCI spec.
+ */
+#define UFS_QCOM_MCQ_SQD_OFFSET		0x5000
+#define UFS_QCOM_MCQ_SQIS_OFFSET	0x5040
+#define UFS_QCOM_MCQ_CQD_OFFSET		0x5080
+#define UFS_QCOM_MCQ_CQIS_OFFSET	0x50C0
+#define UFS_QCOM_MCQ_STRIDE		0x100
+
+/* Calculated address offsets, relative to mmio_base */
+#define UFS_QCOM_SQD_ADDR_OFFSET	(UFS_QCOM_MCQ_CONFIG_OFFSET + UFS_QCOM_MCQ_SQD_OFFSET)
+#define UFS_QCOM_SQIS_ADDR_OFFSET	(UFS_QCOM_MCQ_CONFIG_OFFSET + UFS_QCOM_MCQ_SQIS_OFFSET)
+#define UFS_QCOM_CQD_ADDR_OFFSET	(UFS_QCOM_MCQ_CONFIG_OFFSET + UFS_QCOM_MCQ_CQD_OFFSET)
+#define UFS_QCOM_CQIS_ADDR_OFFSET	(UFS_QCOM_MCQ_CONFIG_OFFSET + UFS_QCOM_MCQ_CQIS_OFFSET)
+
 static inline void
 ufs_qcom_get_controller_revision(struct ufs_hba *hba,
 				 u8 *major, u16 *minor, u16 *step)

-- 
2.34.1

