Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D76C606A327
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 12:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nsY0T+WO;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D1Wtq8pK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9/6iJ08
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4FFD4405AC;
	Mon, 14 Dec 2026 12:19:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nSbLMIWLsd0A; Mon, 14 Dec 2026 12:19:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 97EBB405B6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797250793;
	b=S5YqWzi332B5ruHdI+XBP5OHauifAV3/LhNUqV8iK6bOSh44bNJt5KFvWUEZHnuwiYsF
	 US2MhdIgEOSH4oUWWOQLBOaso+g0bpWlf5xG70EZweFFt2uoacIHefKeiTWEUPj3L5eCw
	 SA+lWVd4O6vOdrplC+g8X2t5/B+OQBHHeecASFhZ/uHkhmmg/eaOYQYyLpZcq/Cn8e/0o
	 P30Kv4RClkqYc7aI+rKGo7j/CowhPiocrT3k+jhpUSp3BBMT9VWwHRVa4f/ppiIWhIRDt
	 36GMiIDk3o/TL4VWuT2yryD3BVaFBCRf0XkvMitUIbhPKvN92KARIzqh55x7FzX703g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797250793;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4XHoH6L/MxZ8Nl4q03BQVcUVlhLmfdZrBIj/OYS6cmc=;
	b=qhdkmYkXfgrg0tP5o3WHsS52TY7ARv1Zxdc4+q6lxzOR8iWrBGyzbWtoaYMla/8zpq3+
	 IVtPNqm35EVjOs/T8nKTcILqofTkdtMvCeMFCeJL2CuHBvyyuP5areWG56lVD2fLzclLn
	 TLXNhZkKwIlTzVlw/FhDRo1z7Tidmr4PdyxKZ95fZ534HZZh2rUFn6x8ld0swe3bDUjUr
	 7KWUZ4hNjzpM6MeDEWtYgy7F0XJQQDc8hn1qHcdiLvB2DKsrNYP3uw1kwxS+cjKd9XJTP
	 40JdL/hNjIPgBfldt+iJTgZh9ZhYlrZO0uqx45L6eeQeEKwDAuwdAu4AxBYJbaGZPdA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D1Wtq8pK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="h9/6iJ08";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797250793;
	bh=4XHoH6L/MxZ8Nl4q03BQVcUVlhLmfdZrBIj/OYS6cmc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nsY0T+WOp6lOYgmEM+idqpZtPVMhROKxtDaB2xvYABqI5OkwflUXd80KVUCM+HsGL
	 n0vQ2GJyVjbEJKlvcymAmshZYf38NrMOLKMHMPf2Pi73A5rC+jasRvhf93sY4XqKRB
	 SZWYFC5dCbrHaZf+jzy6jJAkiqWqDjSsUDNQ8+rtzLiGUaS4x5Y9FXoFra506d6LnE
	 tSoEtZqUskkiQM7EbKpvoAqJe5w/9N3AyA2kmDZ+YSQ8L0y4gs9EoMnvMfN/yIwqny
	 g3EXLHI4DBkiSiFgdtpgP2E87LyR3U9tLo6X0NmgU9bEnz6SQ2/JNkofI4U1E2ud+r
	 qhAL0NDmeNpYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 97EBB405B6;
	Mon, 14 Dec 2026 12:19:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 21D94778
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:19:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 06989405B6
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:19:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lr58QPqcPSRP for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 12:19:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C271B405AC
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=igor.opaniuk@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=D1Wtq8pK; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=h9/6iJ08
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C271B405AC
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:19:48 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEBHdAK3345440
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:19:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4XHoH6L/MxZ8Nl4q03BQVcUVlhLmfdZrBIj/OYS6cmc=; b=D1Wtq8pKxHFM6oac
 IXnq5v2Qt6c9R/f4yIdf1p+7bQv0Bn7w2IrMxplikL0ddp/ox/cuFHG/llMqB653
 ozXBPGpB5Y7KxqZQ0K09nAaG5UA4wVtnRsnbiCvmosnVBZccLP2SXP6B2fuI8JQw
 X/Cj15MLKOKk9vvOCuKsWkfk6ARmifKLd3OvO0/nTDo+AHeYWSHMMb6XVDiJwfZy
 60DKhsHS4uFbJSnLDCpvHxxclv6XEUyEYbH+rtrjZ0cOeVs9M6vxwuSJ16WH1+wu
 9yySv5K0Q22KRE6nqc8q4TqtvSTRze7KshgUuYJ1/M0Vl4nHY6oN+JgnExBKCeOx
 M0T6aA==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kr8xy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:19:47 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id
 956f58d0204a3-67a781c1069so5585972d50.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 04:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797250787; x=1797855587;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4XHoH6L/MxZ8Nl4q03BQVcUVlhLmfdZrBIj/OYS6cmc=;
 b=h9/6iJ08pARGi8M1utqpJI2jnSWpxsGTu4R0D5I2HcTmx+4CW5Xvv1f/Jer45kvnad
 oHPAiqNEdLFv3f9lqSaCrXU4Ukl0+P0aOSvo7OxUSxRHRK4Gai8qkqm9myONroIoMy9T
 FAYZDLmKkNIH96IlG/ap4DNYqyxpRiQrSA0dpjGYKxtifWNvheIV0JC/xYwQobr+QRh4
 y0Xf/Yc7E2LMAz3e1aJOQqoPWwTvAB6YiWzizODjFUN5WylWsUZwsTS576X9RwgJrxbH
 jxs5+j+1ZROmkxoW9SgjQZQuhrULAaN+duowz/9oqN0pvoOWB/M9h2tyU5g5vd0nEPjD
 3HVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797250787; x=1797855587;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4XHoH6L/MxZ8Nl4q03BQVcUVlhLmfdZrBIj/OYS6cmc=;
 b=scLik9CC5l5RFtQe/2tW8wd1wNtZMifOxx+qL1vWGbs7V4oDWvOjSxxyj8xKJdQnlI
 gyhT4cgt80tAtTM8JlPaX0l4kVBA0jzFL1OxVNmcW9x+EFI8QyB4xHV22Q3OblS1TXgr
 rRVfs2Fgb6YV5njB7GFcMT8hsPug2p5EPQ7ZviH+STaM9m89jPIGud4nOno0tEwQk4EP
 W3RPbl//IyB2fKqjXyyjiF1lBWvk/VEmAIpgZ9dC3zGkFpH0T4HIjQlhUAEYyU0ScAvS
 urbDC5EHw/VMYz2jQJ6+280BU3fvALlYuwJoIinLIRQQ+c0GVrULbKFd+EEj3Yd3uq7p
 b9xA==
X-Forwarded-Encrypted: i=1;
 AL+hErG6efAm7w6ZNsDT/uyOaaWf+bTQUX0chbVsBmmktHecoUiQLkYTf0iin4S2OKzdY9EW4Ij13+0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHbxbfHm/F2pv+Q+nFJOHWDlvfXihogoxf4vP7LkabeOkzAiUhG
 zyvUagIMzoMKnCIfPochkSEbi6XroA6JipQjagoZjbb52uDmf4VUQ72OeqyO5SHrbvP3zaTOPBg
 gsVKIvJG1HUyFB1D7Ss3plA7YS3QGzeR6zbQ5/NnSRoij73TC/NG9tl1A7P1ftBrDMOnm/iOnJh
 d9EVnDgBpuIg2xfl0a/BRft0HIBM8BF43kL9cpQyHIULqVzQ==
X-Gm-Gg: AZFdTZfIrSu0PRlIQ6adtb4sBDG7H9USbWaYvlSyWqFRFiU6dMYbWXbyVUGYpj3+zBR
 cCZzpnCp23f/rYlyzBCB3vhntbPovMVTVqioCMPxKYAB3b8BGsDXs53o4DfF2juaixWGqM8plLQ
 UnBJJoDzbpi/F1RrMcJ98pbaYRR5pqzMoQTK/rlWTxDUl5ZNqvUBj60Og=
X-Received: by 2002:a05:690e:1c09:b0:67c:2396:325b with SMTP id
 956f58d0204a3-68067df8523mr3176013d50.59.1797250787103; 
 Mon, 14 Dec 2026 04:19:47 -0800 (PST)
X-Received: by 2002:a05:690e:1c09:b0:67c:2396:325b with SMTP id
 956f58d0204a3-68067df8523mr3175998d50.59.1797250786378; Mon, 14 Dec 2026
 04:19:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261115-qcom-geni-mixed-minicore-v1-0-bce20aa8f4cf@oss.qualcomm.com>
In-Reply-To: <20261115-qcom-geni-mixed-minicore-v1-0-bce20aa8f4cf@oss.qualcomm.com>
From: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:19:35 +0100
X-Gm-Features: Aa3M54pVQj-OlQY67nTZ12jUNbTxKgHK_gV2amBV3TNJd5zl1tLhoM9aNdXRwok
Message-ID: <CAPzfCAa114z3pcZ-=PA4oLdkszWi51_RPNVH2ys9NdHV1dV5iA@mail.gmail.com>
Subject: Re: [PATCH 0/2] qcom: geni: load the firmware on mixed minicore QUP
 wrappers
To: Sumit Garg <sumit.garg@kernel.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 Simon Glass <sjg@chromium.org>, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Heiko Schocher <hs@nabladev.com>,
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfXysjigRPU6d9z
 ZpwK6Kp4nLnv4UihulNWDYB/UBpleubux8FkiK9cPdfClFUNPYev5N4B0h2AlvI/og9fQL4wrG/
 K+/8lxA/LlkD5WUvkNz+gM21HC0wkQrn2wZd6Ytt77yw5V8fsQHFxcGvJAI3Bz2BxAzrbmKoSTX
 CjNIkmLqfwwSNp7sKM8el9IFFEcINMoUfqXekq3PmLERl0dcOBMHBwjPbXBEZyiFnf7pLySE+B0
 CrwDb7RML/GPQpuwefByii1fM9jzpPwO3LGB6Iwpo94DiBmG8eAflh5u0njKRhwHMzYuVPWUt4A
 +1Q/xGwBGM5AM8a6NBWgjcES5ubnuNWh2+5SB8vBuF0oOaFvcPzkFCKCNFeZ+XpLLkcO2SzA/NN
 a7O/P94g3tOCNwatc+vnUyp+GipGxbuCQqQHrS3Szufi3ucedVRyDWB+1nZRxd0AJnOW9eabxrg
 qDNG1ggUqizjnO5FdKA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fdee3 cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=cm27Pg_UAAAA:8 a=1VxDqnHFAAAA:8 a=k-42gJp3AAAA:8 a=p-LfKV-GAAAA:8
 a=Tll6xP2JO11ZbsGs_y0A:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
 a=cvBusfyB2V15izCimMoJ:22 a=aZ5uHUMKh6B-zo3GvD48:22 a=uCSXFHLys93vLW5PjgO_:22
 a=97BuGM4RKn6GwmfqMd6i:22
X-Proofpoint-GUID: DGQ9qupY7HQQr7A5gMX_AkYJZ3NFUhQ-
X-Proofpoint-ORIG-GUID: DGQ9qupY7HQQr7A5gMX_AkYJZ3NFUhQ-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfX9MF33zsabFeS
 u/z9PTZgOCwNGIGN4lL0D3kxbMIWNhIADuAOhVYVot1x2pdNBqa9h0QAz2vNdwT31e1bQ7qotrd
 E6uQPIM7p4kxjwHZsugwmEjQ8DsBEMY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140048
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sumit, Casey,

On Sun, Nov 15, 2026 at 11:49=E2=80=AFAM Igor Opaniuk
<igor.opaniuk@oss.qualcomm.com> wrote:
>
> On QCM2290 (Arduino UNO Q) the first QUP wrapper mixes serial engines
> with program RAM (SE0, SE1) and minicore engines (SE2-SE5). Since the
> minicore support went in, such a wrapper is treated as all-minicore,
> nothing is loaded from the firmware partition and every boot prints
>
>   i2c_geni i2c@4a80000: Invalid proto 255
>   i2c_geni i2c@4a84000: Invalid proto 255
>   serial_msm_geni serial@4a88000: Invalid proto 255
>   serial_msm_geni serial@4a8c000: Invalid proto 255
>
> followed by "clk_disable se failed -38" from the I2C error path.
>
> Patch 1 uses the built-in minicore settings only when every engine of
> the wrapper is a minicore and the table is built in, and otherwise
> loads all engines from the firmware image, skipping the program RAM
> copy for the minicore ones. Patch 2 stops the I2C driver reporting
> -ENOSYS from clk_disable() as an error.
>
> Tested on the Arduino UNO Q (QRB2210) with qupv3fw.elf in qupfw_a.
> Not tested: an all-minicore wrapper (IPQ5210) and a board without the
> firmware partition.
>
Gentle ping on this one

Patch 1 has Sumit's Reviewed-by and patch 2 has Heiko's. Sumit asked
Varadarajan to confirm patch 1 on IPQ, I haven't seen an answer on the
list.

Varadarajan, could you give it a try on an IPQ board? If that is not
possible soon, can the series go in as is?

Thanks,
Igor
> ---
> To: Sumit Garg <sumit.garg@kernel.org>
> To: Casey Connolly <casey.connolly@linaro.org>
> To: Simon Glass <sjg@chromium.org>
> To: u-boot-qcom@groups.io
> To: u-boot@lists.u-boot-project.org
> Cc: Neil Armstrong <neil.armstrong@linaro.org>
> Cc: Tom Rini <trini@konsulko.com>
> Cc: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> Cc: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> Cc: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
> Cc: Heiko Schocher <hs@nabladev.com>
> Cc: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
>
> ---
> Igor Opaniuk (2):
>       misc: qcom_geni: use the minicore settings only on all-minicore wra=
ppers
>       i2c: geni: do not report a missing clock disable operation
>
>  drivers/i2c/geni_i2c.c   |  7 +++----
>  drivers/misc/qcom_geni.c | 28 ++++++++++++++++++++++------
>  2 files changed, 25 insertions(+), 10 deletions(-)
> ---
> base-commit: 36d2b7b46c77b44021f0a6f36684a123e5560492
> change-id: 20261115-qcom-geni-mixed-minicore-d99b809a4751
>
> Best regards,
> --
> Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
>
