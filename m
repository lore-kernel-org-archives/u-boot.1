Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B392606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 07:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RmFyD2wt;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EbQMaUFE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jfVUB4FO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 09567405EF;
	Mon, 30 Nov 2026 07:18:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fCd5B89D2rjU; Mon, 30 Nov 2026 07:18:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 743B440587
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796023084;
	b=gc07xG8OeiMABQAL2yF0vwyeCgoFjWI6szjF4koqOFWFqykDliigufTf4WNpBnSewNAF
	 Iy+uKAsoDA0jL5MbJcgb2gAsmJ1E/wcWeO+SzCqCnUo81cAA7mV2U0No6AVMkRPIN0z+g
	 R9oX9ABkyAqkwyxmX/rjVZWo+WmR4fgFeQ1U5p3tdeIV4RsWdMEZ5dPU4iJ85m714hgF7
	 LFosotajl1e6WAWxv8gUDbR0a8JjmDZst3dqaaAf5rTKCrwES4ZE+s7mFsCrwuF1pICVb
	 tw7qLJtx+15q1CoMXcYuh5hPMsXI+ydSWaM+7LZcZ5g0tky/SXo5YIHu3lzfFkqvhiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796023084;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=JFfr0LCsctqh0aspVM7zh7HnyC6fkix50rKm7bjJXHU=;
	b=ix+do8aR/Y+vUAQJ0+F/Ear/iXxwR/1c/TMooQUTnRRdrpSXfX1riq7YDlsXafYo0Snp
	 YsTBlW1HJSdNePLJFQoizNFrl67RfjZyPX9BHTIStegPdPGSs4yd0n44RJznd7xxI9Fkv
	 Ctot2tVHJ7pPO6ZDiQ9FrDIjhEDTTWt9qOJYDVp0AvujjrgTkZnj9FByH2OyYJGALH6RF
	 po70q3yNuFfxT1h23zknGyrDVDZvYsTCsuZL0dPYuiXKw4zBv1xNFeQ+HUTfzl56gEmfo
	 67tbxndHUOcnKEB11iub3yHI23TTRYilI73WS5cHiwjC6w/Mj83rHGXj24wYiJoLBgw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796023084;
	bh=JFfr0LCsctqh0aspVM7zh7HnyC6fkix50rKm7bjJXHU=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=RmFyD2wtLFqtC+IaEm2iCngx8uOsqZQt6jxJenznWor65lBPlludaG9Dfd1x3r2CD
	 dXICt8WM++cGs/1IubHlOYDgAk4+cdp9ieSBO/JLRV5xQfnG6paLtWNxK2MBALsXNe
	 sPEzsGrLPwEKorvrXgVOkB7hSI733AY4TWlJ4XrzLfSlOo8jEYRQZrjOo8zBIP+8j4
	 pHzY+ZcdXtXrRcSvNY+xvbLB7Hmj9Qtw77w16MjoklW8dBbGGbAoZQs7xFOZGpiTgb
	 JaKMxbhGZ5PqYDQrE9fO9CLVdgCHU1qqZV8BzEiinymKOB/qmKm8mPZxbg8z9ehkcG
	 pZXfBuskeoZnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 743B440587;
	Mon, 30 Nov 2026 07:18:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D7F20D1
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:47:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BD9A180A68
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:47:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hbHMKMQIzTKA for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 17:47:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ADC4480A5A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=lorenzo.bianconi@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=EbQMaUFE; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=jfVUB4FO
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ADC4480A5A
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:47:16 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ATB05HQ3254046
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:47:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=JFfr0LCsctqh0aspVM7zh7
 HnyC6fkix50rKm7bjJXHU=; b=EbQMaUFEQXbSxUWTcA0/4CsPzKfRUpNfonZZre
 vOvsl5DO6dcYCKJVU2lpnwn89HNlURTXwg3xLR3m03VAf5GHCE3pWrCZEhTPojoy
 Yze9aRfeG0KTaqql22Ov7FTQbiPyVfwlAQa/eJV8TeVMy8oJd6fiGrQ8Aevj36zY
 3RfoLSmajMUOojgndCyZAMqkj4IUs9Om3aFOF5Kka3FX/qDFxLIfHV+f/u/vToUj
 L9aF4AHVR4doJIToxv3PW32ssV0/Vqe7QY6Gm98MvEwPp4wK+XD3aUEf+MngAh+9
 jJS12onNDBgyXLlx8XnPlkf+XuoTGkDpn9c7ybRflV4dCGCQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7be68-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:47:15 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f3969a2a7so1347415185a.2
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1795974434; x=1796579234;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JFfr0LCsctqh0aspVM7zh7HnyC6fkix50rKm7bjJXHU=;
 b=jfVUB4FOi2Vo+0KDpRiB3uEVyf1zvVtNYsnFIlcpOzYKaZAag+Wm5gGw+24dbLkaHe
 hespFWO0dAFADtAhWQT4IP/b5xvnjh402aKdmIzbQCT9PAhbPIgGfl5tfVQn26eYtpu/
 v76ipAwHS+2VBLJJr8QGGrhZ/Jka9oLwOrYLywM9tWNpqe3SwE4mPl++KpJJ22X/fqBA
 z8hJcFeh2Zg/9oQHR7VIZHzc8FdMnNMCOjYvi44Qm37IIbL3oORUgd/xaG1DcHNQx4+W
 Ob3N+rwPOW3GyjyAHRLlCuIkRLgbZb61gCtkQ5Uxx0WeX1kDXmpLE0LvPQm7aJ73S/fm
 srOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795974434; x=1796579234;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=JFfr0LCsctqh0aspVM7zh7HnyC6fkix50rKm7bjJXHU=;
 b=r4PSah52E6EwPb3DszSfz9yl5//9WK9V+Xyjbl2WzkYA4xhXR8Sb9XMupK7EJbrE8N
 76iGzr3wwhJBdQhK7/O5hR4MFwFKcSWjdHTZNXsWEngQHYt8XA4V8QtnVYhBFsZ+nUvO
 NlONAxurPr0PUsHY5O33qLgkKIL8308a6ROIOTIRtcG/J81Yg8iT92KoWpy2sHGuLhwG
 VSK153UWgBwAizxRGQsB+cIynFuPwF5csLBOAg82a4E3gZ5StQHO2UZkAtmWN6f84le8
 DwrugBIv8/ciLRS7ZCW2Tc4ZGCVztqwk0DMxl9NO0uKeoeNucrTt2WifJvGC8UhXHTRG
 BrAQ==
X-Gm-Message-State: APuU4Z9DsKtgsb3puo3OlPS0zGbronXtw60Dgz2u+e0KcQ8PMOIqHwir
 GiLnpLsgWyxnrMelgquT05SwL6jdRJdl0CaucLYXfIK2zt9MAim6NIBK6Ka6Hz0xiyvE5rei8jO
 gxSTEyVFuDy4rlhRP4cnKctC5hlepLoWlnGS7CAGz/johEuT+HT2Y11mkhuTqEkXnA5UcPCE=
X-Gm-Gg: AZFdTZeosaq/iz6+ESeK7UIScdNSSqtVN01khsx1+wfMve8NMX8YyaZk+MOLimAxwcJ
 IGJDfJyRRtLePfYcnaEpOQg06y3r9DXVC0w4gAHmzrNR5kAJbcSo7PCyxYdjMCRTYm8GcSDljox
 t9jqvrS7NuYlQV/vN5kKq4RBy1g9tXpx/fMSpbytbaN2x5pJwj1ovOE+jOh2Afynw9XYVJsaHhM
 Ov9X6KHk5RZVGI7irNS3qLT/o2+Y8zuZ0/PcoMRtwMFOA3DeRxcPq/v2gyHF9oRPlN11AozztgT
 BYIYwE5rb3gTv8lFalEYAdj6NJ60XIZgJVQShcOUbt8NsgGd1qvY1Ymc+Bf6RpDalK3hXkRMhB3
 WAWlBkOf2LY8U9TJdTFmmhiHLA7r6WQFLVwuHnBMxPJgC39GlbF5Oml4XVTqPdsw=
X-Received: by 2002:a05:620a:730d:20b0:94a:96e:82c with SMTP id
 af79cd13be357-94a096e0bc1mr1949280285a.6.1795974433978; 
 Sun, 29 Nov 2026 09:47:13 -0800 (PST)
X-Received: by 2002:a05:620a:730d:20b0:94a:96e:82c with SMTP id
 af79cd13be357-94a096e0bc1mr1949276385a.6.1795974433282; 
 Sun, 29 Nov 2026 09:47:13 -0800 (PST)
Received: from localhost ([130.25.105.85]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9065744esm488650945e9.1.2026.11.29.09.47.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 09:47:12 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 18:46:56 +0100
Subject: [PATCH RFC] net: phy: atheros: add QCA8081 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-qcom-8081-phy-v1-1-949729e8547f@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNL3cLk/FxdCwMLQ92CjEpdsxRLI4NUi8QUkxRzJaCegqLUtMwKsHn
 RSkFuzkqxtbUA1GcX2WQAAAA=
X-Change-ID: 20261129-qcom-8081-phy-6d920e8ad4d7
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>,
 Tyler Baker <tyler.baker@oss.qualcomm.com>,
 Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: 8DUjAZOS6LeV7wfoBNYT5sOTJbgFmqLJ
X-Proofpoint-GUID: 8DUjAZOS6LeV7wfoBNYT5sOTJbgFmqLJ
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0c6523 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=aZh-AL7DpioLhmU88G4A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA3MCBTYWx0ZWRfX8qWi+kqx+UPt
 LzxTQfiphydGfYmv+YbwreMhbvtu00q8FCZfnDccVkO+u7RC6h+zzC9NWveYxYeGGyGZSop+1rA
 hMCOhXWCAMHv58/+PGy2Gt5tK1t5nEg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA3MCBTYWx0ZWRfX+YBmxYl+HHB0
 lrct5oV9YcyhHI5/KjwwhXdaI8J46BdZvctjokcGKSPDImYJ5NoXdUm5QU/na8R0FfRSXIoeypH
 S2mb8hBmFH38H0ZljwQ5Pt28/YLZ/avzzi+wTyr+ZYZJeBdfs66n0O94AH+6SV49Gyp4K7afBPZ
 oBzUs+dpiJRQ4c4pOo3Y81+dfSUee61sqHBqKNh4voyyDHsYS/0C5m0X41Zm0MNhMxmiVt3VDCF
 0bDPMvP+GS1JxMRiwHzqnxmTh7Sz9cCkVPdE4N3fvnKTE1bshS6j8vWMOB9sZNYNMIx06L1CtEo
 OVEr1uVuFHYStzh9GceSTpPLfZkQhdAfij0tBTnPfwSjANjZRFZCIEBg1OxKJqp/g0+wMWRw48E
 0AA3FOkE08LiA3teuITDdSo4iBrQj2OQxZr2ZuFELyvLYx6F6ZvSHMh6HABb1Z+plCCEkKfwf3x
 BOxgUqlhGnCJcPM8OoA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1011 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290070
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

From: Tyler Baker <tyler.baker@oss.qualcomm.com>

The VENTUNO Q and the Lemans EVK connect their EMAC to a Qualcomm
QCA8081 (PHY ID 0x004dd101), a 2.5G copper PHY. U-Boot has no driver
for it; the generic driver neither advertises 2.5G nor reads the
resolved speed, and it does not know that the host interface follows
the copper speed.

Add a driver after the Linux qca808x one: advertise 2.5G in the AN
10GBASE-T control register unless the chip is the 1G variant, take
speed and duplex from the PHY specific status register, and report
2500BASE-X at 2.5G and SGMII below. The 1G variant is detected at
probe time and re-checked when configuring.

The SerDes FIFO reset is released on link up and held on link down,
synchronized from the PHY startup path since U-Boot has no
link_change_notify() callback; failures to access it are only logged.
The SerDes is a clause 45 device at the PHY address plus one, so a
C45-capable MDIO controller is required. Forcing 2.5G is not
supported; 2.5G requires autonegotiation.

Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Co-developed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/phy/atheros.c | 182 +++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 179 insertions(+), 3 deletions(-)

diff --git a/drivers/net/phy/atheros.c b/drivers/net/phy/atheros.c
index 61525f68c35..0b1991bc31f 100644
--- a/drivers/net/phy/atheros.c
+++ b/drivers/net/phy/atheros.c
@@ -45,9 +45,27 @@
 #define AR803x_CLK_25M_DR_HALF		1
 #define AR803x_CLK_25M_DR_QUARTER	2
 
-#define AR8021_PHY_ID 0x004dd040
-#define AR8031_PHY_ID 0x004dd074
-#define AR8035_PHY_ID 0x004dd072
+#define AR8021_PHY_ID			0x004dd040
+#define AR8031_PHY_ID			0x004dd074
+#define AR8035_PHY_ID			0x004dd072
+#define QCA8081_PHY_ID			0x004dd101
+
+#define AT803X_SPECIFIC_STATUS		0x11
+#define AT803X_SS_DUPLEX		BIT(13)
+#define AT803X_SS_SPEED_DUPLEX_RESOLVED	BIT(11)
+#define QCA808X_SS_SPEED_MASK		GENMASK(9, 7)
+#define QCA808X_SS_SPEED_10		0
+#define QCA808X_SS_SPEED_100		1
+#define QCA808X_SS_SPEED_1000		2
+#define QCA808X_SS_SPEED_2500		4
+
+/* MMD 7 */
+#define QCA808X_PHY_MMD7_CHIP_TYPE	0x901d
+#define QCA808X_PHY_CHIP_TYPE_1G	BIT(0)
+
+/* MMD 1 of the SerDes, at the PHY address plus one (clause 45 device) */
+#define QCA8081_PHY_SERDES_MMD1_FIFO_CTRL	0x9072
+#define QCA8081_PHY_FIFO_RSTN			BIT(11)
 
 struct ar803x_priv {
 	int flags;
@@ -332,6 +350,153 @@ static int ar803x_config(struct phy_device *phydev)
 	return 0;
 }
 
+/*
+ * Detect the 1G-only variant early so phydev->supported/advertising do not
+ * claim 2.5G before .config() runs. The check is repeated in .config() since
+ * phy_set_supported() may have rewritten supported in the meantime.
+ */
+static int qca8081_probe(struct phy_device *phydev)
+{
+	int val;
+
+	val = phy_read_mmd(phydev, MDIO_MMD_AN, QCA808X_PHY_MMD7_CHIP_TYPE);
+	if (val < 0)
+		return 0;
+
+	if (val & QCA808X_PHY_CHIP_TYPE_1G) {
+		phydev->supported &= ~SUPPORTED_2500baseX_Full;
+		phydev->advertising &= ~SUPPORTED_2500baseX_Full;
+	}
+
+	return 0;
+}
+
+static int qca8081_config(struct phy_device *phydev)
+{
+	bool adv_2500 = phydev->supported & SUPPORTED_2500baseX_Full;
+	int val, changed, ret;
+
+	/* The 1G variant of the chip reports 2.5G in its PMA abilities too */
+	val = phy_read_mmd(phydev, MDIO_MMD_AN, QCA808X_PHY_MMD7_CHIP_TYPE);
+	if (val < 0)
+		return val;
+
+	if (val & QCA808X_PHY_CHIP_TYPE_1G) {
+		phydev->supported &= ~SUPPORTED_2500baseX_Full;
+		phydev->advertising &= ~SUPPORTED_2500baseX_Full;
+		adv_2500 = false;
+	}
+
+	changed = phy_modify_mmd_changed(phydev, MDIO_MMD_AN,
+					 MDIO_AN_10GBT_CTRL,
+					 MDIO_AN_10GBT_CTRL_ADV2_5G,
+					 adv_2500 ? MDIO_AN_10GBT_CTRL_ADV2_5G : 0);
+	if (changed < 0)
+		return changed;
+
+	/*
+	 * With autoneg disabled, genphy_config_aneg() falls back to
+	 * genphy_setup_forced(), which only encodes 10/100/1000 in MII_BMCR.
+	 * Forcing 2.5G requires programming the PMA control/type registers as
+	 * Linux does; U-Boot has no C45 forced-mode helper, so forced 2.5G is
+	 * not supported and autoneg must be used.
+	 */
+	ret = genphy_config_aneg(phydev);
+	if (ret)
+		return ret;
+
+	if (changed)
+		return genphy_restart_aneg(phydev);
+
+	return 0;
+}
+
+/*
+ * The SerDes is a clause 45 device at the PHY address + 1; this register
+ * lives in its MMD1. The access below is a direct C45 transaction and
+ * therefore requires a C45-capable MDIO controller (the Qualcomm EQoS
+ * MDIO is). Buses that only implement clause 22 cannot reach it and must
+ * not be used with this PHY for the FIFO workaround.
+ */
+static void qca8081_serdes_fifo_reset(struct phy_device *phydev)
+{
+	struct mii_dev *bus = phydev->bus;
+	int val;
+
+	val = bus->read(bus, phydev->addr + 1, MDIO_MMD_PMAPMD,
+			QCA8081_PHY_SERDES_MMD1_FIFO_CTRL);
+	if (val < 0) {
+		dev_warn(phydev->dev,
+			 "failed to read SerDes FIFO ctrl: %d\n", val);
+		return;
+	}
+
+	if (phydev->link)
+		val |= QCA8081_PHY_FIFO_RSTN;
+	else
+		val &= ~QCA8081_PHY_FIFO_RSTN;
+
+	val = bus->write(bus, phydev->addr + 1, MDIO_MMD_PMAPMD,
+			 QCA8081_PHY_SERDES_MMD1_FIFO_CTRL, val);
+	if (val < 0)
+		dev_warn(phydev->dev,
+			 "failed to write SerDes FIFO ctrl: %d\n", val);
+}
+
+/*
+ * The host interface follows the copper speed: 2500BASE-X at 2.5G, SGMII
+ * below. The FIFO between the PHY and its SerDes is held in reset while
+ * the link is down.
+ */
+static int qca8081_startup(struct phy_device *phydev)
+{
+	int ss, ret;
+
+	phydev->speed  = 0;
+	phydev->duplex = -1;
+
+	ret = genphy_update_link(phydev);
+	if (ret)
+		goto out;
+
+	ss = phy_read(phydev, MDIO_DEVAD_NONE, AT803X_SPECIFIC_STATUS);
+	if (ss < 0) {
+		ret = ss;
+		goto out;
+	}
+
+	if (ss & AT803X_SS_SPEED_DUPLEX_RESOLVED) {
+		switch (FIELD_GET(QCA808X_SS_SPEED_MASK, ss)) {
+		case QCA808X_SS_SPEED_10:
+			phydev->speed = SPEED_10;
+			break;
+		case QCA808X_SS_SPEED_100:
+			phydev->speed = SPEED_100;
+			break;
+		case QCA808X_SS_SPEED_1000:
+			phydev->speed = SPEED_1000;
+			break;
+		case QCA808X_SS_SPEED_2500:
+			phydev->speed = SPEED_2500;
+			break;
+		}
+		phydev->duplex = ss & AT803X_SS_DUPLEX ? DUPLEX_FULL
+						       : DUPLEX_HALF;
+	} else {
+		phydev->link = 0;
+	}
+
+	if (phydev->link)
+		phydev->interface = phydev->speed == SPEED_2500
+				    ? PHY_INTERFACE_MODE_2500BASEX
+				    : PHY_INTERFACE_MODE_SGMII;
+
+out:
+	qca8081_serdes_fifo_reset(phydev);
+
+	return ret;
+}
+
 U_BOOT_PHY_DRIVER(AR8021) = {
 	.name = "AR8021",
 	.uid = AR8021_PHY_ID,
@@ -361,3 +526,14 @@ U_BOOT_PHY_DRIVER(AR8035) = {
 	.startup = genphy_startup,
 	.shutdown = genphy_shutdown,
 };
+
+U_BOOT_PHY_DRIVER(QCA8081) = {
+	.name = "QCA8081",
+	.uid = QCA8081_PHY_ID,
+	.mask = 0xffffffff,
+	.features = PHY_GBIT_FEATURES | SUPPORTED_2500baseX_Full,
+	.probe = qca8081_probe,
+	.config = qca8081_config,
+	.startup = qca8081_startup,
+	.shutdown = genphy_shutdown,
+};

---
base-commit: 40bafcab3bea0511eb3925da2f0fdc1df9758e3d
change-id: 20261129-qcom-8081-phy-6d920e8ad4d7

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

