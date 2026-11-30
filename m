Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9A3606A327
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 17:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uoeBWcxW;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARZX0bfu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QLGZBiEt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E9AE1406C7;
	Mon, 30 Nov 2026 17:00:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nY-CX7kfC_O9; Mon, 30 Nov 2026 17:00:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2EAA24067A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796058008;
	b=mdtvNkI8ilXtGXKefP1v4TkmOTtkPIf/Lvs7ydtdBVUDvx/a5j5TXc+HPW15TXJvAm3u
	 TtF9YQ+NGjbaIVH0+PbskkLDojfI7ha/8ta2Vsd4L1J2Mi40lXAsNv4rGkBiN4ccm61P8
	 j+PMQu7BrbDkw7zWsVHbOCxHPbi8af7NrACKQ8lAFcRiURVienKoNcgg1dIc5eQ/lT5SB
	 SEshC9NWN8Ly73eQaJe4dSgJbonEiEYoSEI1rp/X4gfVIWHJSlXkWc53ECmwW9FyZjPLX
	 dhpxojyd7OWp9jlaVsGLu8XF1b37zPYPA3UHo2Hc82gbAzTHQDGZ8qIMskNRAOkDHxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058008;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=h3jvY9oZC1Vz1p7nZfuzJ3wKLE6CpuwvqK+M4Ee2DXA=;
	b=WTDMY7tGh6RUr9qlrVi+63UNb2cENf7AQt1CqhrGxZe6wXkCNhHDjwG+5jaq0AwHzIAb
	 2gseQh8zXOTmlCVV0C6I0S/qzH3yztlFYS1cZ40+t8LfxnvUxn1X6yDqPjfPXTtC9/av6
	 NJJD++hvJNndpNM8I+UrH/WpzTSLrW9/RK24ZIoedh8BPuAXwtQh2Qf+iEKmXL6c+shvQ
	 4rongdRw72UdsatgKoXtZPE4i9vFSKH324Meu09CObr2eX108KyhqH0nyPC8Vyore6C22
	 gbRcD7BABIAXPdjoejCgqLEQMA3iDlJPp5o+yrT1FKpsFYeJ9gE+VnA9leuZF4kmALA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796058008;
	bh=h3jvY9oZC1Vz1p7nZfuzJ3wKLE6CpuwvqK+M4Ee2DXA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uoeBWcxWXJc1axCJzbYeb5ulHaBtz2EMSmkKl5h8PqSRr1pWt69OciuRR3pNvb2lq
	 bwe/qlhO7G9VwrF5U4N6EWA6XUXSRFXTiyVR7Y0JGHB9liHwCFHkOQ0SP75Jtua6hD
	 Awb0IWDpDJquG4Z/SuxebxgSqomVXJcoFSH0hZ4h7Jc0EkJKKQEVCNYRPwkq6nWA5O
	 lTm5U16yEPBUC8JnxKpxqu3CBpmBx2FXsAYVVM91QCl7LdgF/HkGkNrcpY5QL0K/SI
	 IDX+mbbxXOLx+2IgNonpsjrfpHHnC/da3Cl6xi5vzm973kDeKldo8/eQUAdll7JZ97
	 L1uWeVbnUiWBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2EAA24067A;
	Mon, 30 Nov 2026 17:00:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B8F62D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9F5AF80DEA
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IoxDgCJfvK2y for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 17:00:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8E72280DD8
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=ARZX0bfu; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=QLGZBiEt
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8E72280DD8
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:04 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjsOi3116170
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 h3jvY9oZC1Vz1p7nZfuzJ3wKLE6CpuwvqK+M4Ee2DXA=; b=ARZX0bfubKJ/kyXP
 IAveoXkR/uc9HnUcsaZnmD6CJM5BKxBylLpBEdHGWYhZhDKQZK+BAwx1EWHKHFfN
 ND+uwvPmN0GSZM/E/6QEz/9m/tzl3TdyfGDA4zCqtydHeWwF/+rKPAqt1Br7pSE2
 8fuFJPXvtrLlcLBrBRG7sR+auIIBHUQ8aj8i3bFG+WS/dB9xKdXdbINj0eUSC5Yd
 w9Cbkb5xAH5jfEaoyAke1y0nndnMOR4xIyKBZtKAbwIoktVwsaDz7038hHmmNkKz
 j5AHps58DNeTRHx8nXwW1p732HejbRgX4VcThn7dGC3NGghq4VHAhhC6hdwNMHKe
 cHd8Iw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndt293-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:00:03 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-14373747468so10346310c88.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796058003; x=1796662803;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h3jvY9oZC1Vz1p7nZfuzJ3wKLE6CpuwvqK+M4Ee2DXA=;
 b=QLGZBiEtX+oXJ4iVJjHEfos4GkzRFUjPGF2TqJPHVL9K71QldFKAVy/t57kBY7RjM3
 fiViDHCTXlT9h2a+zucSbu4FPDLAt8LqFfGWXGOGuHH4uUMnTwdAlIX6f8uvctw0R/sT
 1CBhIfokr4REpoy3/pW7kWbc9eVs9PwzNgZfysZcFRC9d5RasiEUisQX8HEGpwbBqpsM
 f3dd8F38cR55Q1p3SxZJQJSO/BSNihZulJB87PCWaNB9nmlBdt6pTOBYdZVPJU1h+xsv
 YZhlFwZv8Nvt0vlZ2po32jNaC1S4JAbN9qFeP6y//jbc7kAkZO7++AuNYMfaoT9rMTR8
 I4eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058003; x=1796662803;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=h3jvY9oZC1Vz1p7nZfuzJ3wKLE6CpuwvqK+M4Ee2DXA=;
 b=ohbZ+K91Y9hUzD/J3NOzLTyK6kA14/bxSrcYZawMWM6iBC2h6beGVBHZPOeCrDLAub
 5cUhuyjyTe9NbswxA/gQW6hcqRTvKN5lN4EGq9FuK11TWEa5QpD42GujIIAt15gWlde1
 eq5EsxWsQfSWri7Gz5GPA5Gtf367W5smLIFVOWkRN51CBIYGly/C43uRxj8F2Fj6pajN
 AxqEO4Gy2xsYc99AlqAk6F7a+0UMlqjzIGZM5bX3eXjPvuIatuFB4XQImur7fWJ2KYvP
 ZvTaL7mprBcl38alu3ZQ2sL+dNWeX0NPN9TPSe/dHCrV0EPU1nKxWdOSdDXQl/inp8gF
 jIgA==
X-Gm-Message-State: APuU4Z9LA0oRuKrbFHmn4+bX4PgsoL15hRwUVQ7IHP28HsWYQthrqcst
 nr13Elu3d9JnjhuI5nBXMIXsG2NFABXdqUvPHwcesZ2Xe9TIJOadysroFr6pMFfJppHKMe/ioBB
 xVmxZA2F5oqBgCmvyLIeJptZqqlrGHmyhUoDdrgHxf/k1o4uNS08QXlcYJ/Ce2iSOlh4drPhPHB
 +hLHHRbA==
X-Gm-Gg: AZFdTZex+4vSrFxo+AC5NtV8g2aqqKbiE9xGPXAXDtVCQUDZWU75IVGAqxM1L4fHxpe
 RzfjE17n7a2Hu5+y6fQX3UhEsDtrzSNkD/wNnq0U5w86Alg3F3WNf8uXHPn4MdQubrIZczCULR5
 YSN3qNYDb7LSx/8B7gNQ31Aa/rRmJl9sCml1d4YIP/dDOKLl0Yd8IjkCQ3YgTwauzomqoivExmL
 JBxXP63rcZjQoR0UfnqHJsYnIlhoCZHdhx1uDpOGbzjwLKR2IQT0V009ObMP6yfiWbim0/xE2mq
 eBFU6zRxxkJrUKlclAaCXlIsMkdkQfX7sr3F1C2TVWyCEXjf8vmA8ALfj5SMXsB9HuDp9oWDnCL
 E2JvBxeXa+cN+1xqMRBzEHTxAEv39db7MnvrvU27yfzrsNFvWT0UzbximC1NlgwMUBk/PF3r+4L
 WfHXw74p9kWrlfpZSCZYORRah4INp4mKlZy364JFnr8L7yi3lCT2vf0x80rDpyPBmBREg8x8y/m
 3j9
X-Received: by 2002:a05:7022:b056:20b0:1b3:ac53:da84 with SMTP id
 a92af1059eb24-1b5568e371bmr36389646c88.32.1796058002624; 
 Mon, 30 Nov 2026 09:00:02 -0800 (PST)
X-Received: by 2002:a05:7022:b056:20b0:1b3:ac53:da84 with SMTP id
 a92af1059eb24-1b5568e371bmr36389624c88.32.1796058002167; 
 Mon, 30 Nov 2026 09:00:02 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b556829d31sm128939534c88.9.2026.11.30.08.59.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:00:01 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 22:29:42 +0530
Subject: [PATCH v11 1/7] arm: snapdragon: Make SYSRESET_PSCI optional
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-snagboot-v11-1-913401c07698@oss.qualcomm.com>
References: <20261130-snagboot-v11-0-913401c07698@oss.qualcomm.com>
In-Reply-To: <20261130-snagboot-v11-0-913401c07698@oss.qualcomm.com>
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Johan Jonker <jbx6244@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>,
 Simon Glass <sjg@chromium.org>,
 Hongyang Zhao <hongyang.zhao@thundersoft.com>,
 Linus Walleij <linusw@kernel.org>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796057990; l=1142;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=3s7JFk3w+TfB0eRYxXh/JTDSual1MTnB8EMBhrkXayw=;
 b=dPMMzKIfcZQESFHeGft75yaVYLoxeTi++zK14qkG/Zhifhzuq5euVL38S1YjcwwZik8SgvbBa
 ncUl9tDmt2PD5B8mYw9JC6dDPhJKM5pLJtqIVrSsTTJYUW2DQsrddDA
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0dab93 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=881fuD-RhmhaU7In5wAA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: tRII4FLZiLXIOtdXoX0cVt9mAnG_PGMu
X-Proofpoint-ORIG-GUID: tRII4FLZiLXIOtdXoX0cVt9mAnG_PGMu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfX05VViSVwbvgX
 v4V7YnK3MH8zC3fKKwMdopLjd8s7lFZovFKf1qsirJzQ8CY6CZg2LJezqHW86bIYe2QEi70ufaY
 x9cO1wjNhCzBaT7oXwL0MEzQMrxJMRQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NyBTYWx0ZWRfXzmU892AZvy4K
 dOXwEuPIkoN9JUEVDrmmC1JF509I295gdZ806a/jGdyvQEFtW0fw3WuXuo+tmx+dpZXjN4NpgZC
 p4p0ZJlEu77TztOKGbln6N8HNNAcYkR0HMQ+pi2bIPxY3GBVSNbwOwHaZroRRjD5xL+U4gmwLDX
 CLyo8XeBZGI9xapTgHf7mK6kN5UY/nFQc9c0YpZRnXnBp0McpiR+Eywh7xCIVOLcWtidEI4wpwP
 fhPjCTQRrZfFsjnJXk/yTa8/nz2hsl2Xuiyw6G5OQLG99HF9V5t3LNDDFIqLQy+JPntg8UG6hai
 sebMQFZwHUJjay9ePzG1YZU/hpo3Hfj2qZzuoz6mcG+Xq8CtSEp1i+ZrW+OopM8uwWuo3CJxsMZ
 4x8+pbhH/NQvD0sIpl8CzQ7EZ4YFmAFDji5WviOvSu1wtF7Jy8u9PGg2pBDew+LqXG+Q7KFBCSn
 mM6Yv9fWoJHGwmjvEHg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300067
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

In snagboot mode, there is no PSCI firmware and U-Boot will crash if it
attempts to make PSCI calls so disable it in this case.

Reviewed-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v7:
- Make id dependent on both !QCOM_SNAGBOOT_MODE && !SPL

Changes in v5:
- No changes

Changes in v4:
- Make SYSRESET_PSCI dependent on QCOM_SNAGBOOT_MODE

Changes in v3:
- No changes

Changes in v2:
- Newly introduced in v2
---
 arch/arm/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 93a0c663043..ddddd19154d 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -1150,7 +1150,7 @@ config ARCH_SNAPDRAGON
 	select SAVE_PREV_BL_FDT_ADDR if !ENABLE_ARM_SOC_BOOT0_HOOK
 	select LINUX_KERNEL_IMAGE_HEADER if !ENABLE_ARM_SOC_BOOT0_HOOK
 	select SYSRESET
-	select SYSRESET_PSCI if !SPL
+	select SYSRESET_PSCI if !QCOM_SNAGBOOT_MODE && !SPL
 	select ANDROID_BOOT_IMAGE_IGNORE_BLOB_ADDR
 	select MMU_PGPROT
 	select SUPPORT_SPL

-- 
2.34.1

