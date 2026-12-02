Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DBF3606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 04:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yzsvd4St;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2q6Vk/+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=crEwEgik
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E0ABC404FF;
	Wed,  2 Dec 2026 04:59:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QVInPHbba01R; Wed,  2 Dec 2026 04:59:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3CFBC40412
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796187573;
	b=mxcH8wJF8TiZDpi3+7ApnKdGFhjAu9L4u2oGI3hq+8vWw1dtkuWDtQHbFc1a6gSQnxTY
	 vLvGnRqMqAjKm767hX8ZaZeiP2X6OoGOSJf0r+iYgs5v3LQUjUXf3w/ffy7P3zp5be2nW
	 nWMvt4Zv1BJk6ZjgRfRETWz5RO8eVOxHXT22d5/nV7sfWfb79gbo/SFW+lUJPNsk+nQg5
	 Sc3OkH0j4zD79RGOviszNQpRnzhK3CKTpc36WEHJ1Ooe0ynTQSb48fKW1q7Eiz2PBtY6B
	 l+Rl220QbYsCofCvkNyOSO7yo0DD/d2Qeydr5Gc/N1ySSmGzdNV0TOfzJeQVmIHuo0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796187573;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=kVRdztV9+ihwIRFdXZQBl8KwBHByWz4qtmJE1wjQr9I=;
	b=YzbU1wExf98MAqGLxV7ppE+CskFd3GQkTJWgEUvwV50VuecJpRQ6v6UY9KvajWjocErg
	 YlWWqZX0OOQBTPJFLF1/aXq80uaZehFe9EDcWsqI3KfnPO4bElF0LfwDt0H/U0Xt2mKuP
	 pbZywo62LwbyJAD8vXTI071J/tEpBjp0FHaZO0YKXZR01tcmmLh7tLlrEUjpxbCsZ4Ksm
	 fDTKCPKJkXHNfU5iP6zdKE6xeF3H0f9xBaBbWYW+JZ5uaAQwMIgP5a98s01gI0KrSRwX0
	 aepYI1WCiSpIZXMOa8RA96aRRcOwlGq2E8gGVSV7yAXjrqMULUxiHMggwYwnZe1Z7ew==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796187573;
	bh=kVRdztV9+ihwIRFdXZQBl8KwBHByWz4qtmJE1wjQr9I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yzsvd4StldLKmewcPgkiEiF7dftiraYP90yDovDF+ECSM6iUoXUKM21ZrmQHkkn3y
	 U/GeX/4dzgIlys5/U9lhXKqmLJqZmD/Ai0OKhlBwhj7/el0yDIoA+iTH1W5isIzCfo
	 G42Ia1vLYHwaGqtB+E7Xbb/EAesAvGQEu0S3iwesDOzWzSLxam2Y23bBAgehKCJldt
	 nnIO6wJ98HUST/GwhOOua9kQp2Fgl7ZCgloZA4FGgtMLzcoMUHajHdNaef4+ev7FsJ
	 ISV/M575XiNbjAjbsyIdW0Grr8d3tXavzI5c1tN5HiIJy+1ze4YvEGyKgAirKCz12o
	 Qq8Aak9toGD3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3CFBC40412;
	Wed,  2 Dec 2026 04:59:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D836C2FF
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:59:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BE3A240179
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:59:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 229ifMgagKMN for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 04:59:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 356E540082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com;
 envelope-from=balaji.selvanathan@oss.qualcomm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=p2q6Vk/+; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=crEwEgik
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 356E540082
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:59:30 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B22u5vH327190
 for <u-boot@lists.u-boot-project.org>; Wed, 2 Dec 2026 04:59:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 kVRdztV9+ihwIRFdXZQBl8KwBHByWz4qtmJE1wjQr9I=; b=p2q6Vk/+ijjqgK01
 dLHSAX6NWbnc2mcOMM3BPdyLmJl2GAG2hWyVQ7aoFDkaNQ+EYD/8XXIkk3BNflZU
 vvDWtW03GxKDEGRPeFrNfEngN5bbhGMRxtyqimM1gjkyeFw3+PiaDug//G5AP1+d
 BSI0Td6epB+AeVzkIBCCgHjLXbwCwBXqTUTmQZg2G0LOyhX7/guH0VlMK8/x7rNY
 0q4Rb3oJ5DYzVQlNcHbXoE0ldvz37u7z+eA77BV5q1JkxJsS02+fYd81jg0uvAfz
 nLc1Inc8F/y7tXOi7Dh96mSsjrFVoDfmGee7K2/ZMK0ZIoJn6MEBkR5w6AONqB18
 0lWJFA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4ky9tbf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 04:59:30 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso12512348eec.0
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 20:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796187570; x=1796792370;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kVRdztV9+ihwIRFdXZQBl8KwBHByWz4qtmJE1wjQr9I=;
 b=crEwEgik1c5V0ObeH8rlZojnQOPPLSX9S9JtCgvRw1v/eZu7xp0h477TvVVjs7HOXH
 hZAtPardGnDO8m6fju5OZ1U9Arj+xiVhmPmju6pPNc+JkSoLTtmNwnH4PrgaQzPTb1qY
 LB+GsCicxymVz/BINTbC6kQiaOlamQzIS1MpphU6KYi2xmnPt/O91ooaupTo4CgGSb+1
 DIEjPTw6RuBfToJFJ9klc9AvjAhLsU/csLeI7EU/XLqNP4yO979u21egOt5lDeH9oRAs
 RsJ/FUfT2wRyqpa/+V7hACKFtbw/VQ+W383ypx1m9nyH6xfbJHE9PTagVLauqJ62NV4l
 3UeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796187570; x=1796792370;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kVRdztV9+ihwIRFdXZQBl8KwBHByWz4qtmJE1wjQr9I=;
 b=pFXF9lQCjuGGQB45tR+ZwwVIj1iflaaXtwcamzxS1MRy5930nzTKk0KlkcYQdXQHuo
 5u2m+Wfjxu0AVYfRfBm4SCfK4PbwNgYxVC2pyDArnAcoEawh5a325Q/LtoXWv8w/YAWd
 /5nBxDHWv/ncMueCjRwVz4PDMyCtGIaHpRatJWsXfl3Za2YDaQwd9536/xV7GKflUkan
 T8tO2QpMsA+gAwaZuEFHPgtXtF2BCaYlLL13ZZo/GQwZSRV7DgrBkrz1G8+KzTk4q8yl
 VzS2oTUkGnx03cJRKMfMO0tMeMfYCHhBmxMY1aLJcJwLPv0sSooBgw1FwZMGSgJ82ZLa
 HxgA==
X-Gm-Message-State: APuU4Z9THg42c4vSF3vXqCX3TUtMqX3igxPIZAEVIOUEc6gI6v21qkeb
 fOVef0y5axguouQ9l3l/GU6WeO40rgJIPtlfXStQ1b+kMHg1cY2EZqHG3YZruamOPXt3Z3JudHG
 IY+h8xtXjz5rf+5uHxTWjN0+ERc7VezbMbmvbYgkdPvZsGOtnwvHFTmtuVjpg6SukFaeP2eQ=
X-Gm-Gg: AZFdTZfJu4kPyqWrXTMHOTIE8IEDPxoqoIk/lQKTc+IrdFWO03GTtCk/juR9WEKViOs
 qzxvtpUDF8ojzLf0+ExwSeNNm1OUHdh+srfwtGTCQiJneinlNvc5YeCH3IpkwAwMYMTdoJupzC2
 XXKXOXI3iGRxleh+gDqy3C1JJxjqXgVKHe5llkzzTQhxpzrP8dbb2EovH7F4bEmxCUmjYTNUjAX
 MO9E0oy+q9K4/Tsdhqv7TtnS5OTx+vXorcbmvBaLAkJhQykGpdJuk/DD4rvr+ktVXQHSzCjIiGa
 /0Roz74Dz6QMYtnmJV9Wz6Zp7mffgirdD3P5e2KhiLH8cFJGVrXaKZSjm5OYQmIU2BWR2iYqUmg
 DmmKtPAo1K5hYRDjomlMrRMqwYNRPQg75IOTuiVW74tu+uE1qzb1JYig3FSxVksr16ukUcJ9Jzk
 jDCigwuyvkeQV2pkiju6cxOQzRlV5hSg07Xg1KdRI/pFBX8KtoIQMClXAsRPHEXzdV8HmHJHuNR
 yVi+Q==
X-Received: by 2002:a05:7301:6e9a:b0:37e:9a3b:76a3 with SMTP id
 5a478bee46e88-3856f14b9edmr38063397eec.11.1796187569522; 
 Tue, 01 Dec 2026 20:59:29 -0800 (PST)
X-Received: by 2002:a05:7301:6e9a:b0:37e:9a3b:76a3 with SMTP id
 5a478bee46e88-3856f14b9edmr38063349eec.11.1796187568801; 
 Tue, 01 Dec 2026 20:59:28 -0800 (PST)
Received: from hu-bselvana-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566fdce48sm121634180eec.14.2026.12.01.20.59.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 20:59:28 -0800 (PST)
From: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 10:28:51 +0530
Subject: [PATCH v12 5/7] arch: arm: dts: remove Lemans EVK override DTS
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-snagboot-v12-5-ecff58506766@oss.qualcomm.com>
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
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796187532; l=1338;
 i=balaji.selvanathan@oss.qualcomm.com; s=20260213; h=from:subject:message-id; 
 bh=GM7e+hKlcoJXfn6OgxQ0cxZG3AGbFqYdzicz1CMYx3w=;
 b=b7FUI82hll6VHBne6dN19PqmFlItW0nDQ6+RFbiAMnHl+OWix0P3bRg37yhUIxE38UF6g+KAe
 NhI01eynZtrAE8xUeExAdkLMApRmgKG/a5nQEns0zD4WnYRlt/BAqc9
X-Developer-Key: i=balaji.selvanathan@oss.qualcomm.com; a=ed25519;
 pk=CDpYiUU3SH7KGEtsBvY2tBGPiWfMxqWJF0p2LftOfnc=
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fa5b2 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ctXGKKDM2EbYtGMECBwA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxOSBTYWx0ZWRfX15MyAXSv5GjW
 AvEvn8WCQAnNUTLK+YVz/ljvhRVEk867b1x4m/ATJKH9J8CFcUSxPUrUk79IxshlGKaFcIfUdii
 kYu73ZVnbb7dtGn2pyGGiG5oF4pcB6c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxOSBTYWx0ZWRfX3ZuKeoJPwRKR
 MxWvDFs9nFlKGs5tIMdBRK2exr4PloUVImEeL389kaXRwFnPQhNztuFBRd7bntCH48N05iWwBSu
 7oNXUKH4JT5GTawCTZhqGOWT7u4teIWF/3t5bZLstVFKgFoHQGgyrchhuCHzY2lZyQHJYFztqRa
 WHtMiJ6VTzzIQWbKxc4KE6usGMAb+0tQxG/xocgKBMpt5p3mUKLx2fykEimBPBYQu4Dlz0O1ko3
 niQndmV0nele/Yv20RPluNADFJtwT+asiViVdzoPBxgYtCmA9TPQoW0SHg8h4qkuHF8TZofyVO3
 nhfhpGP8dhJuyEDREaUmJwlyeorQKt/NRwi4RkXz8mtAF/WYt8WFhdrrllhthD+PzVy25yKkl8H
 jvdrQMZ7GnYxmK0buUwpTqaBAGZpf6h9TgmNEhSrM8Fcy8FJjaiZm77uRlOSY6v68gwGZxKdjYl
 +upZ9JXGNkqcMHDa1Kg==
X-Proofpoint-ORIG-GUID: CAg3G4FeBDJhwZ7reCTzy8Ezqx0riOE8
X-Proofpoint-GUID: CAg3G4FeBDJhwZ7reCTzy8Ezqx0riOE8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove Lemans EVK override dtsi: arch/arm/dts/lemans-evk-u-boot.dtsi

Memory node is not required as we can read the memory info from SMEM.

Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
---
Changes in v10:
- Drop the SMEM series dependency, it is now merged

Changes in v7:
- No changes

Changes in v5:
- No changes

Changes in v4:
- Newly added in v4
---
 arch/arm/dts/lemans-evk-u-boot.dtsi | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/arch/arm/dts/lemans-evk-u-boot.dtsi b/arch/arm/dts/lemans-evk-u-boot.dtsi
deleted file mode 100644
index cdd3d32f61a..00000000000
--- a/arch/arm/dts/lemans-evk-u-boot.dtsi
+++ /dev/null
@@ -1,19 +0,0 @@
-// SPDX-License-Identifier: BSD-3-Clause
-/*
- * Copyright (c) 2026, Qualcomm Innovation Center, Inc. All rights reserved.
- */
-
-/ {
-	/* Will be removed when bootloader updates later */
-	memory@80000000 {
-		device_type = "memory";
-		reg = <0x0 0x80000000 0x0 0x3ee00000>,
-		      <0x0 0xc0000000 0x0 0x0fd00000>,
-		      <0xD 0x00000000 0x2 0x54100000>,
-		      <0xA 0x80000000 0x1 0x80000000>,
-		      <0x9 0x00000000 0x1 0x80000000>,
-		      <0x1 0x00000000 0x3 0x00000000>,
-		      <0x0 0xd0000000 0x0 0x01900000>,
-		      <0x0 0xd3500000 0x0 0x2cb00000>;
-	};
-};

-- 
2.34.1

