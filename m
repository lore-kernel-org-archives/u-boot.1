Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524D0606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 11:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QO6ZqUYt;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CT699sJS;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hkMHiNJv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 98D7C40AB5;
	Wed, 23 Dec 2026 11:40:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wxe9J5gksrCf; Wed, 23 Dec 2026 11:40:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC9A4406E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798026046;
	b=QwMkZw3u0iWGof0S6fuQoHesTyvh9eCv8uyxL7YMtmW39duehx+u37eUH+BhkOzwRWYN
	 tYBZVRuLD+YTzt9MrhlQOX55MjHniWbgz+0jBl7ng8I/gdIe6g9XJ1Xa01TMVzG8FL+6y
	 COB3b+TlNspF0AQmE8phrs1MclhGcKl89aIXoV08vVF5HnNVEUsutmduz7mnVKqCbR8pZ
	 PIYIUTqmmzdist5T4kaiRWwHs/yg8ra3JAyoNgvUdvehbPYXaFAFLpTRC6BkZmeoI0Fz1
	 99lK7RgVU712SrYjoW4WKxpGSxyAemBcgvxKKFUMTtFNmeaQ3w7mqGfrZU8WXiVoCxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798026046;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wnGeLhf2YyMxAlZ8yAMClX2ZcsuZwFruWNMp4xpzA1Q=;
	b=ANE72+zA9LaA29mMu9IfikZ+E3uGBDyZKqsQzzyjzhCHaSuxVrkB2Pr0ipHd9sHMvRTh
	 IMyXODNTbDIedS9tPVI7wTQrLhnGSnA4w+BSnTLBc7/wtqTd4DO9EmlBx+G1KwtYtyjoR
	 DvgDCvR9wT3kfl/VQ9YqLQO4Nhxkzi6PXKwEWLwQYQi+dFTdoYNnOvdmYJyZ4j4QccVbe
	 zz17ewyKuJ7V8VG0YrA9pqSJaJJ7W6NlH2Q8+9ZBtk7rFd9GXf+kYOJcc+Xu/Ga4xPENv
	 LP+jBJwPQxU3O2A6VGgP+1FOsAFYwixaEMAD+QYTdoxpD4cAIzXijZVLFiFJR9XlDCg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798026046;
	bh=wnGeLhf2YyMxAlZ8yAMClX2ZcsuZwFruWNMp4xpzA1Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QO6ZqUYt0liKq55XqPZ03MinRF+Fbilekax8t4492WRWmTCCV/VCtM9vtAQWAOc1N
	 SkYxtosQLmDkqEvcBq2ugjCcdFmZIGYbY5CvChp1aoD9VYTWm4YdcE/suwykRkX5YQ
	 AKqqB/2wlkjrxD3G1dbwaflyvR0k9uuPXKejniQMZsLP3XKrAsUiTEyZyaNnCOjap5
	 iAoDezzhx96ttyJE+KfXM7Ur1VOsy69TAh3fDECMbZaTxiSBQcHt8mZTi+S3dXr5Gb
	 791wqFPevswxUMJ6xpir/wLeMlpKJqMQWqb+4lTRSS8mowIFExkS92PkNLVduFNI6S
	 YvhRRPZpR9Sdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AC9A4406E1;
	Wed, 23 Dec 2026 11:40:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2101575
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:40:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 02D1580F1C
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:40:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nG3vaR0EEkyI for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 11:40:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0A30780DEB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com;
 envelope-from=varadarajan.narayanan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=CT699sJS; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=hkMHiNJv
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0A30780DEB
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:40:41 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNBSUYk2652937
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:40:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=wnGeLhf2YyMxAlZ8yAMClX2Z
 csuZwFruWNMp4xpzA1Q=; b=CT699sJSukWuUZvCkqyt2/xOB0DZGkZ8O/vS5Tya
 xcecsg5lSzNi3XwT/KL+7as+boHUoQxLjsgechu8k/9TwN/3Y0GHxJj5GpiU8rK0
 MNehdEjHn1UrSAwrqcN83FmgvwyHUT7trFI9KRqu+JcqV6ray34WfyN1YoDvw3Dr
 dDBpCr06yPUE1bQ0Owl5qst2zLip2vzI7kgbIg8SOxNDi5jm6giBPdFlVy/U/9aJ
 WgCDTDcj1tJxELa54Ha7OpNqmtW5hHSH5iCa+38/yFqmOAWe5OrAVZrzYV2FWwBl
 gnzDXK84LcfeLmcm6m3oOkpK5HYBwSo3K5BWh69Kkn4irQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st8ury-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:40:40 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-341eff9e381so899378eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 03:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798026040; x=1798630840;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wnGeLhf2YyMxAlZ8yAMClX2ZcsuZwFruWNMp4xpzA1Q=;
 b=hkMHiNJv0q0s48js+/jOfeJR6xGGvEtgohLtF2MX8b+zEH44lL8LMY+GqFcssCs5wR
 R+E6GreVvTxoT/AhDYg23LDSSpUllY35ZWc6f4XQETCEpk5ovdV2SYWv1kHxMpnWXAsL
 0OTyo7GLv+oxFfOTVnE0nh8NB/8zty6LDHO9pXNJ+a3wRjc5kvnyDlniI++NS1ba00Fa
 OGFErWqLFhPvMq++iFysaO3dCORSU3F8LvlEwsOSpG90ABLzZ3Dn7EIccdgk4a1uaWCG
 Y0aI7pGdolOO3KYbApJJSK8mVkFNfiDP2T4xF6JJX4Iko/IeHHEpbzQveWCDBjOjFdY8
 XvSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798026040; x=1798630840;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wnGeLhf2YyMxAlZ8yAMClX2ZcsuZwFruWNMp4xpzA1Q=;
 b=WTq7TIIA1MxLBrhrPrBDb4zrcm/kH3Y+iRdXRyrIoj5T1P/00XzlRHR/lvndQU0WU2
 1E677mHT6/OZizqO2XpZrsY2OU34IepMDv6ILZBUUNwtOVzIgDXjmiRhlp726WZdE/Aj
 5JM+8K9Ih6Zi6SR8XE8Fugb+FlSUfxV8vpYXj30B0CMkRJwCd5BQIyvMdrtXi1WWkyMz
 QVb4edEgc8bzD1mZJjtVZ9lv6esGfUDTR4veBrUZ67JaCA8FWogVwUO/qQOxKVfjSC4h
 8g2UY2oOM1FqRTjTG6yxkEK0Zzqb90u+OLTfr63NaTWdObUwA081RW58W2oY2yy2iOYB
 Z10A==
X-Forwarded-Encrypted: i=1;
 AL+hErE1asetGf76guLuDjEqj5qlofrFIuy6e01YEfL55s64ghSEYnOIz0tW0Lk5j+GroQTUIMpZdZ8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHvQd5Y3QRnegnH7yX/B+vfxOJ6FL8IWDhWdDRRhJ7hVlhK+UAh
 SMOBEF8DvyaYJfbRXNyRITCKr1Rn3JxkYQOs8KDgoSOhgUmxECV/puHfX9X2Qpyl3dUBWG6fZe7
 8RSaWQTcoe/EamuTfJEYBvstuHbsHM15+rjrETXi9oeo6AKCrvtALkgHVWpsCDHo3AcAphyQ=
X-Gm-Gg: AZFdTZdC4C9Y2oI0Py8JMVVo73dZbSkVEIbNleFuL3+lXsSdoQzmJS+leKM9l+0PZ9Y
 MafcXbmg8rOGfN19K21p4XSUwIYGCQiTY8Yst+ken/IX3DQ5tQGc2qeo2ygtjUOEYi4jfrZpyLn
 +CIbwDxvy5w5YqgCfSHmkedqnwPJCDRMj3rIOVTbm3jH75Mpe4KaLTYPSykWvSwUQ8FXoefwvpS
 4/IjZiP92+TesFaqJch2T5XhXE2iuvCi9M7wdV7rzgzl7H1LsPPM4dPsC2FFiHoZ4tSuIH13Gxx
 a2xompOgfmute+hkzhZH9JFggoSfdUmGXfH0VZgQiZ/tICsRi2ytsShnkMc7eSPkK2rZatC76ud
 FmUJ7y1FZ/geuNSyvkVqJE3Qi2ozCVewR+oPSL9SBADPfVhCrht9ltFcKKWbm3SqkgVvambEnaQ
 aYX8zDUHb1OFdw7Rfsk7QMwzF5YVUaJ6gGMExLalL9B5JvlQMYA/CGtAweqDw/PWw/Wi+ydQUZD
 rwAhGUL/mbjKIr18A==
X-Received: by 2002:a05:693c:2297:b0:38d:a31:3ab6 with SMTP id
 5a478bee46e88-38d0a314168mr3139702eec.18.1798026039868; 
 Wed, 23 Dec 2026 03:40:39 -0800 (PST)
X-Received: by 2002:a05:693c:2297:b0:38d:a31:3ab6 with SMTP id
 5a478bee46e88-38d0a314168mr3139659eec.18.1798026039106; 
 Wed, 23 Dec 2026 03:40:39 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a363e7csm41476256eec.17.2026.12.23.03.40.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:40:38 -0800 (PST)
Date: Wed, 23 Dec 2026 17:10:32 +0530
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@kernel.org>
Cc: u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org,
 Casey Connolly <casey.connolly@linaro.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Subject: Re: [PATCH v5 3/4] tools: qcom: mkmbn: Add support for ipq5210
Message-ID: <ayuzMFExvrb+4x11@hu-varada-blr.qualcomm.com>
References: <20261124-ipq5210-v5-0-b509d2b05180@oss.qualcomm.com>
 <20261124-ipq5210-v5-3-b509d2b05180@oss.qualcomm.com>
 <179749498246.26825.14410474013082795438.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179749498246.26825.14410474013082795438.b4-review@b4>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NCBTYWx0ZWRfX4vKBbXxGO4/V
 sIx0/wu1BDEXjbbuEfasODFXuWW/tOtmHk+1jKqgEPZRgwnnfQzrnjTxAzPH/8lrHL/G8vrBJ+D
 MaPdSicVrla+M7EFtjc2yBIZJMpf5zI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NCBTYWx0ZWRfX4XwFJF2oAvdg
 hXkvErjUe+7fa3OUedjEYTlC1mAKMCoFirLNF8EmLkUgoIT7KLQu6eIkg6a6cpr+2WsqbwXlKz9
 EZD8Lqhvti643XM1pT2huGHBswlQ8L6sjZyqy1Bkv9X3me/pIJ8gBHE9ysc0gaNb9kPJjLwgvz3
 V6QVpa+zhDVPOd/E8v/TA/oyTJqoScCjHGSzjr+7ZLl7vOrpNwdiSkEI1DOyC+M4MG+TLCHUnP3
 eIJUjdVW+8Bx/m9t3tKGOQK5S2D52I9WeOkxqOnAL4Kqj0dtYuYBVyLdf8z2I3srmOViPzu39+p
 BmdXD6ULKMEdlwgt2GHCeJ4xIY9US/DEYcHUle2xsaZBQ9TcihM8wleeMYefw7GWJ2asyCdRlcf
 3GcmqunEdIFManDQ94WnN9UoeE12SnumFLdB87I01STwoC5QLHEt2qutzXcS2CEOAh/kZDCV6WH
 XDUdbmxJPz8WVeRRHDw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2bb338 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=ZT2swYE1FI0N_oLfYXkA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: tBRPcDGGCmqKf84HQv3vACESQay8fpuZ
X-Proofpoint-GUID: tBRPcDGGCmqKf84HQv3vACESQay8fpuZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230044
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[...]

> >
> > +MBN_ALIGN_SIZE = 4096
[...]

> > +data += b'\x00' * (-len(data) % MBN_ALIGN_SIZE)
>
> The commit message says the ipq5210 boot ROM expects a 4-byte aligned size, but this pads
> the image to 4K for every platform. Why 4K, and is it fine for all the other platforms too?

This is per Casey's feedback. I'm not able to find the message where
4k was suggested. Regarding all platforms, please see [1].

	"Pretty sure it's safe to align all the images...... we really don't need
	to be adding bogus flags for this kinda stuff."

1 - https://lore.kernel.org/u-boot/83cb6bab-ca75-4c26-8363-19c40ce8da21@linaro.org/

-Varada

