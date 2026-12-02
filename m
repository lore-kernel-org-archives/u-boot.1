Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA12606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 04:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=krNu4fC6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PHn9M5mG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KYcK9zYf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 65EB280BB6;
	Wed,  2 Dec 2026 04:59:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id My0xE6zQWeox; Wed,  2 Dec 2026 04:59:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9014F809D3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796187548;
	b=oxIx3WYSRz028oPA3qaphV6fbhY+WxjPghS7CUvsQCmH1m59AWXkHzssp0ISMq3KqHmk
	 PNpcEsSea30epg5SGqtYlwhJBIfuE0qswemhxK+TG44LYeQCwm/wUIc7c5Vhz+wqQlCeC
	 eD4quQuDUzbY6gbvrZWdGSKa8KTNdxz5PB6Ew3l+Jho21fTmvZO2ys9jh0LWZPP9VZHld
	 rMKtxkl+haLbXITe+92ohT8COIdOhsvwHIZeFXNnibFYD/+0kF4+dEzXx7AdWs660ywWg
	 59Sk5mpCEEqneUycSEo9goOSGpCTXpOyv5hn9mjD6g+XXRpRqvLz8tkPYzHhDdXhU9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796187548;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=h3jvY9oZC1Vz1p7nZfuzJ3wKLE6CpuwvqK+M4Ee2DXA=;
	b=fPGNwbTVGouUM+qqtSwn6bOfmqNY8TcNWCcwyKURJXAUcxSgq0wry86rJ+lJqAUr9Zj2
	 sDuFsWw7/2kK+iTLJgVcTg8W8RCjOee0EDyivfAwCPnaH7VmSVbg83wbJ/Qv3rjMGNivO
	 sM0vsCkrixn/eBVY8oeiCEdEwPp0LFAV4sDAftJD7utWUwna+d0+aY1wPaDgS3MhP0JHV
	 Ws99DhrXrQD5xqoFuautU0PxxWiTzN7rVMFipFbUWqv5T2cpImrMEyJV/Nc8hssEpInXt
	 53gnc05Ju94Uaw+zcopEKLfOn0U3lLcCYWfoHFwWavXox5PfoexeLYIhs7hhOEeFztg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796187548;
	bh=h3jvY9oZC1Vz1p7nZfuzJ3wKLE6CpuwvqK+M4Ee2DXA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=krNu4fC6D8yszXtuwTtAi6gtkHACdw+REwJXJRQAlJ1UFEHVPYgHhUlosB+vxQZNb
	 7vxl6QMenM8WE7+dAb0dEeYNEbWLqzC4NFvsboE7HXZWo10Jed3FNhvd4LLTJLcH1u
	 lqwnCxS8jvBV0gKCUAAkdmu9dZ7J3f/AwZcGwEFOx8zEDV20WlrkguPQgS3tkeJwEe
	 SBoH6Ga9+kfKdC0s9ybX+SfX8VNj5dugyKkUI+cysiuF6DwFtuO4pJLzJGNxoVHcRd
	 yQ5ROyp4hi+ip9qA1rWNQzItl1IT8xBvD8LfSjkTkbuq4xI18aa80iOhtz6ITWO7BR
	 ce1JwBXXH574g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9014F809D3;
	Wed,  2 Dec 2026 04:59:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B51502E4
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:59:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B2C83400AD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:59:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4JHQCTLJ24X4 for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 04:59:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B4B9B40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=PHn9M5mG; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=KYcK9zYf
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B4B9B40082
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:59:06 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B22u9bJ3933044
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 04:59:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 h3jvY9oZC1Vz1p7nZfuzJ3wKLE6CpuwvqK+M4Ee2DXA=; b=PHn9M5mG3+3xoF4T
 D158x0wqS4n91ZqdxiRnmV+zFid5O7aG01xd67c+UER0wBcd6DRY4zdCm4feRuCV
 tfRIqmJ1at8VULu7XaeljIZBC+Nl6i+V0VyUXyOn0Pv2aTqLcJZC6SXc/AZma0En
 MszlKgse2VLFQ/jBGoHd9tCr3NqnJhUYskT9AZY6zpNg+ycwUVRFYHdaMZ1d0DM+
 Qbs8aHjxcDF66m8OgKrm5lY/K+kmUV8/8XL6N3VenGWcYFu5nr6M6jstmpwsKaR7
 3B9lzqvi8e2vDxD39qek7Dmv18ri62pS5glSGzzDWf+ZVhG+0wRvLNm9/tuG+1fy
 FK9sUg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax25jh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 04:59:05 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-3869865a304so15372144eec.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 20:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796187545; x=1796792345;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h3jvY9oZC1Vz1p7nZfuzJ3wKLE6CpuwvqK+M4Ee2DXA=;
 b=KYcK9zYfCnG0qAhrSKwJ3N5IfNdhPxFkwobfvfFxlBEYREkjHUeGJfmKIy0T2vN3Gy
 xnPxvaC6ipGetI3Ebdeg4+HtSGpFE4vcGa2zPIV7X2odIIqz9PIPIvZK+3r0pdmt8lRp
 xwva3eIVXm0jQ+HOldhj2SIPfnzZeDykatBpPYERst68rE9XvhA+U5YyvaupA6Ou4d8n
 cKysQPZXlwFFV1GuRL3Ge1Gm9dcTqY5GryfIjMztUufbQO95dolnmwQgz4N2eFsf+cQW
 lp840K0vrr3rg1i1aZAoiGihThkgfTDIwTaaS9+kCWl1UujXpYIvqs0tZjkFNuJbf2Mr
 Zwow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796187545; x=1796792345;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=h3jvY9oZC1Vz1p7nZfuzJ3wKLE6CpuwvqK+M4Ee2DXA=;
 b=NtPaFR2GQ6hJLssCSDZJNiCN2GlPwoCcj7t5Y56fNcFDCCOD8Y7fxlxeYoSxFTWbAH
 QqVnSHcphjuaTcKQsVufIGdRSJ9ugGA02QB6zfcnS5pntzeiROI/R6Mgi+eSwZ65Hbnp
 mEPsEwpZXd62gHMN/fGFRc1//6UUSFBJaLZjpKKrHTg6FAihm0FLJaZtJxiEOxP1gQn6
 ftQ3zvPX0d8qvYDIXoKd1+mSLhN41VhHPCWLM4khCt32eHaxwYLF1PndkD4cKoSIhlKm
 Ivp2Uzjs2I8ouOqu9Ln8wu8ZK2cx6VNZ3DAUskGH8l0qH5twQBCerW7Y1eqaEmiiGSP5
 0JjA==
X-Gm-Message-State: APuU4Z9c++HPt4ns6hTmEGPfc3ZiXbxmU23FqDdyo6q4LB44MTeKsONL
 4M0paOH07HwlQjq9QSms/PfgEdwjraO0Y0YUNs2+PY8lthD9gYi/k3Hr/ymhSYujRSbqMpsAIOd
 JRlZJRM4wyXL8BtvIFo7csOzb7dAgRtNKDouGSTfV9gEJW33IcsuqkAqoCcuqdpL4WtnynV4=
X-Gm-Gg: AZFdTZc17wViBnWjXtgYfWkOlfgEclhZsIylwQL4bfeUx+8j+9qjthx6EDvmLwd9r25
 aLZqF0sy3IM0mqo8/o4OKCR5Fu5yvvzjAcDqvJucBtOeiaXcI0vAOQpEG7sO/ZpwtsnCmGbcHID
 TiOAU2A1hd94+gHPyYY4jdY+HkofzSRrFVLupF9hejh77NBoWm0oUhc+6OzJXNb8ek06YnCtg41
 yGa1lmWt7scoOn0R5E0XwMySG4a2536MsXHc+njl2wBdmzgLaxJFTvZznFskz9VhGFd1kyg3yYB
 mVLXNod3ZvCHqkyrAHQnFCzHXCuAHg+Pjistm4a940sjt2xv7HaIig217FzHE3zpQVh6PPsrumz
 NWDcpyWCqb/F7kDnf6NnfZ17g0qyhNmoGUQIJN7jly1i7FgENU+B3DoCYRMfePlnooOgOTtBnjd
 FM3hweeoRnir02Wdmy6LLFd6KRy8NGVySPuUQpp/OJqNkcfZSTECwEmaeexwZptKKLnBQAdFXk4
 mS58w==
X-Received: by 2002:a05:7300:cf1e:b0:36c:b138:651e with SMTP id
 5a478bee46e88-3857093fd1cmr44554321eec.22.1796187545035; 
 Tue, 01 Dec 2026 20:59:05 -0800 (PST)
X-Received: by 2002:a05:7300:cf1e:b0:36c:b138:651e with SMTP id
 5a478bee46e88-3857093fd1cmr44554289eec.22.1796187544503; 
 Tue, 01 Dec 2026 20:59:04 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566fdce48sm121634180eec.14.2026.12.01.20.58.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 20:59:04 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 10:28:47 +0530
Subject: [PATCH v12 1/7] arm: snapdragon: Make SYSRESET_PSCI optional
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-snagboot-v12-1-ecff58506766@oss.qualcomm.com>
References: <20261202-snagboot-v12-0-ecff58506766@oss.qualcomm.com>
In-Reply-To: <20261202-snagboot-v12-0-ecff58506766@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796187532; l=1142;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=3s7JFk3w+TfB0eRYxXh/JTDSual1MTnB8EMBhrkXayw=;
 b=Xfo/uQt71HcUf42PceY+G1gS/0B1L6B8LyvRBi/HCjuMhL/BT5ED7ngYEr8F0q07MUlIWkNFq
 O9cU21kxowgCpWbuJ4wr5r4YwOpKUcAuM+8u1QgNMo0ZIu4z1YQVrfh
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxOSBTYWx0ZWRfX9HRO8lXIRdMQ
 TR+JZ9Fv3hwjp/oYmJ7APNKTO7fIclqEUR8AjV6f8rwlmA8VWVlghNcd+TasY6kCy0lOUhFY9yL
 4ABUryhFiBGydvCPULZn7Z0haAaGrCc=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0fa599 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=881fuD-RhmhaU7In5wAA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 1UssnkTVAV1KFRpx3rqkymKE_WntnLx3
X-Proofpoint-ORIG-GUID: 1UssnkTVAV1KFRpx3rqkymKE_WntnLx3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxOSBTYWx0ZWRfX51pfy4h6kpTC
 HHb0mOrVhQSQVj3XNWmzO0TJM+Zs1pAi2oOV0jYq8bWB0OnkidFkgIfz5f2cIcFUYQHSlTbuSFN
 XQabyne3n4fneUpgV89G6/oRIHB5rWkJDNmKUhwhfXBoP99Rs4gYHJjXjrVUOqEE+zrRKlMQg9X
 2V3LVh3PLlGIS9JWnRkueOFORY8PDL6wSp+y8khUXxtajDYimXacrJFKybQ7WyYuI+PfOj8mL0q
 mCD8jzXfGWz5afm4h0DIboX1T7iFqzppnFdoLLvsQlsWJrYLy6sgoGVaZz1O2Q6qlFAMR/e7Wyl
 JvW9TOIkMjGTMCnkvo2eWIwdHgGI2vTAsM5PE4Eal0hUnieVms9vUkVLGRkEVeSlXzdctOaMzSP
 xoI/a+qVgMZmqkRpzT7eFNM+LQFPnNBv1jRbYzvL3SenAa8bc5evu9Q4y7rJTt2ceoEqL7PySp2
 GC99e0R4cRuDPG4MzGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020019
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

