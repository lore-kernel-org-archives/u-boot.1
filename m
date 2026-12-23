Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30A0606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 18:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=b+2J91nG;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YdJNs5NJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=crs2bhHb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A01A160B1A;
	Wed, 23 Dec 2026 18:04:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M6UnmEvXZZrx; Wed, 23 Dec 2026 18:04:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B31DC60AED
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798049068;
	b=OnAGR3v1gPpDyAHDBn6j8FPC940FZm0GlOkP4CM06o0B7YYnXSBTfa9GT9Q4Ds7lktv3
	 rLoBjnfd40r3hbm9ZOiQaGjrusQzC5HiIgG6MYBtvNj/4dk3Cxq7ATqo6maBOqnSi6hRC
	 lKZwMMSLiOh6Ilb4Row+SVcn8dAcCPaQRXWg0SjHKRLExoUr2SGJhihgnNDhiTLr7dhRf
	 PP7DDp/hbMmLqUAE2HD8m2ADiMAVp1/VxOFNp//UD9xiG8u+2MVnwJV2QZG7d2KGkTPFp
	 GeQPPd+HabsQjQdLay4PkBkngOjzjDIjQr+U3aTdExhrl4TaSfd5hrKwPs0r0nSmctQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798049068;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9TgS9RlvcqPOXxT28sMR+Lof4zsd5Jcq/sbUXDkg5bE=;
	b=tRHMsv1xwChTE7+AiQZPWuir21wQ4OfXfkjtfkNF7znJiT3UdBni7by+n7u/VcSfMs13
	 XflZDsoScdPI+zebhz3Fr/295O+CAQp7or6T716FEi/YyvKbdESqA81EXDnkkjguFLtqz
	 UfMbpkWpRiq+IB4yZz946AI9niQFWXY0L+BUfkNC8SUd68gkpe+MACor9OvN4REcf9sC6
	 mL4Io14Ys7lvlQcVK6SpjRLVY6fURzW45hVwB8/qSG2yYs3m1K3zHfg7kOPm+dt01I1pA
	 +QVqMPbOKQUG61GbotL+YohDFtzmPjXmkKo2wxt8KfaPDnmv+J0vlZGTRd8YPtKya/Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YdJNs5NJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=crs2bhHb;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798049068;
	bh=9TgS9RlvcqPOXxT28sMR+Lof4zsd5Jcq/sbUXDkg5bE=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=b+2J91nG0HRImCEC6J/pDNc6NpTs82pWzk/3Gb4IC3fbNRzVZUAMJKGncPiwx97JJ
	 VxSTK4FT2MbsP4GEQP4TU3+fUY+wJ+lN4ujNFUppOCCsylfuJWKVMvMaCrXcH0bGSi
	 HCUQ2MCfWzfLvDw5sxLgHpr0PeC7NbXzR9Czbyfk48PdhWceJpQZdIXIpOyWUPwIri
	 ZuWohLdvhZF7rYURFVwGOgPnOdZP81XhfXxLdFcpzwDa8mFl87RA/rE4zRUFaB3WwL
	 ar8lL8dVXRhG5zXekOyGbN6kxMSPXHjZuGbebscVqwhW5c1zmOccXcWcgjIQI8Im1V
	 o9tp/ikhjHrvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B31DC60AED;
	Wed, 23 Dec 2026 18:04:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AB2C1105
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:04:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9C78D60AED
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:04:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mi4J0lJdYT3O for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 18:04:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B43D460AE4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=YdJNs5NJ; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=crs2bhHb
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B43D460AE4
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:04:25 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNFpaQ0512010
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:04:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=9TgS9RlvcqPOXxT28sMR+Lof4zsd5Jcq/sb
 UXDkg5bE=; b=YdJNs5NJBL+qE9mOTTWUiS67iMPDKOMTl1coafo9vgYD0JfhGP0
 wo04onb6ixEp9FG21Lo5W41HWouA/+IqQuMtyGlOZR5FM8pgYYpTdrjTz6YSwU7c
 OfNINeuRysQA/25efY4up84hDbmCzOUrrdZHVSGD/TBfpqw2O8fUP4P2eXNnkP9q
 SJl+CuHXuD0ukxvghVBWfvX4A+MmEANbVLy/hMcOVwMeqFPHHfGgdLvvVKVUeTeV
 og4afmEtpbjI/lZJGN3mOVHoQz43wwezQfr+VxVQZ8Ya/pSPnbyOT+IgbdwMbq05
 iVHDVk0w3rklG/kzz1MX/3y3dGx8WKZUuCw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp3br8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:04:24 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38d15a426ccso564061eec.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798049064; x=1798653864;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9TgS9RlvcqPOXxT28sMR+Lof4zsd5Jcq/sbUXDkg5bE=;
 b=crs2bhHb2/3EE6GUMis2Nhl2Ra5Ge/hQx2DkXkEgs/0mJ8KJOwfxpelPanWIaABPM/
 mwCeuE2e2QAmJ/Cp55PgDI2T9WPEWnOd9xbRAxJZHbc1au6ePqzxr2UWedN50xLwt8gW
 V7DbQOo/5tVQX4MzKWTx5IWnHRDfbYsTw7FU1eA6u0QjfwjpWFii1zfMSEhh2JwOYzo8
 LmWr7oI1qrfqSO+N+v7oUqTMdrm1L4b9YcWR09DlyK1EAWIbx5qMBwUpvfxjG6xbIFo4
 56u1yTb2NMx46+WX4SUcT6R0WWz+LeVyyyHnzl9VImmpg45kDIHa2r3Yhj0aC5pWvsGS
 bJOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798049064; x=1798653864;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9TgS9RlvcqPOXxT28sMR+Lof4zsd5Jcq/sbUXDkg5bE=;
 b=HxLoJ4J3lf6L51Z+3Yq5T5Vd63HGFhWZcAE9oefqztIDx5T42B1gRebpLfxRoW/zRK
 SxIQtpKHzTq85592F7Ie2z0MDUv02edwXlxE3kcHbr5soSE+bENFtOtAyCrV7N+br4lm
 wATDkI8xZLtZb13WUnbiG35e23Fq1avlZD9pX+XEmES5E5IWtJjhvRe4I2KmSViJH0F0
 8sg6Ltu0CPZfWyqkEoxHtPihZ3p0dJe3g1YBO5JXvEdU8J7DHJXDIzGuvCKko0Kw9WKC
 JRIqHbI3huc8zaPKy04aS+1b7JTba95eCIicph1BGNa7JAy0GUyJiRUBi/XuTQXPnuMR
 wg0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFFWxVxxV8foPvkb3av9IQuc+9qHev+FEmmwmCQjfpe1JA+8SyTERYkLxwzXJ/qepbZXdBpUbs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFL5VumAGONatWXCBQ/T2LWOluCtUP0oSc4mnUYVyrz3G6sHCKb
 9bOtnsVgAqYYcZ5eUN0y5owWKuM91UrqxSBEZWa6Eo53OAalRm67R8neODGocqYNrCtmpec2CRm
 8HqwvIFrC9Te5CJ9M9/eycGWPtletIrh78EVl+sOEVwnp/rFEyscfDfD91l/wbg1a4EMVfcw=
X-Gm-Gg: AZFdTZc42Q1rypuGiyK27WTdIklltVSG9sHwjN7B+wvoBjWpUAWpDcnokl0+izUjxm+
 /1OQYpe2i6PxeFhMaWb8pR0vcNiuDVsNkh6ZKqO7Q0fP93A9z9f+qwfQgOmQFUrhalyeIVo3xR0
 ojLyauN6jAvXhfTeji6FqZGaES+g3/SYrytvOwuCnnVIMvkWL5ojMHMfKDHXzixEp3p1tHpdBZL
 cxQKJDrQ1EyR9YltIJGq9sbpeZj7YiWPicLWX+GEsJVZq3z/tCt6C20Z/+sXodjKAhfh19Trfic
 ERiLzKDrf8sJTclXcLWnlTz5bjjMViMusuYMgt+XPS+L1iR4DNzgAP9+Cgpa2b+odu6N5jUX4cW
 nSbynAPlth7LRrsOqqaHwme0cskWjQsRZM2mmELu9yFymctYHokC7RIUgL8ceF05Gw1sprtq6cJ
 3YVQCGqhQSakPgK2ExNu/J3GDeV2dpdil1t2viLne6s+0lIbvOpaueLHY6z+urMZ5BECVCW8FTM
 1Vj9ZQ=
X-Received: by 2002:a05:7301:9f04:b0:38a:500b:e0a7 with SMTP id
 5a478bee46e88-38b1822f3a4mr8473881eec.9.1798049063838; 
 Wed, 23 Dec 2026 10:04:23 -0800 (PST)
X-Received: by 2002:a05:7301:9f04:b0:38a:500b:e0a7 with SMTP id
 5a478bee46e88-38b1822f3a4mr8473843eec.9.1798049063223; 
 Wed, 23 Dec 2026 10:04:23 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm43882841eec.20.2026.12.23.10.04.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 10:04:22 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, casey.connolly@linaro.org,
 neil.armstrong@linaro.org, sumit.garg@kernel.org,
 aswin.murugan@oss.qualcomm.com, Michael.Srba@seznam.cz,
 balaji.selvanathan@oss.qualcomm.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v2 0/2] arm: mach-snapdragon: Add runtime U-Boot multi-DTB
 support
Date: Wed, 23 Dec 2026 23:34:10 +0530
Message-Id: <20261223180412.2920129-1-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2c0d28 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=MtsTlCmk6b0hCnvWXXcA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: lutHkrLZWRxfUcJvfr7EQV1M0UX9NmWq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX6UMub1m4yj/l
 QOE1h5B1GNJ/S7m9P8A7ECV9FM4xLsVSnrozi+G3W8FK+l9axoZHD6b7AHEI74Gp/oCSDEfgy0x
 WqOy9NYNmFt5DpeVEZs6EKBoMZjH/jc=
X-Proofpoint-ORIG-GUID: lutHkrLZWRxfUcJvfr7EQV1M0UX9NmWq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX1enGQcNmBvd7
 CpE3AbHGWGVkfrabTP6TzWofZAHdt+CeCqTjHYUxCA0zV/NuGW3gJYNtQqKeYZHk79jzzYLv02Q
 hoD8aw7aLU1m1DJgQtw0hy/A4XW67jYJg8a9QiVZZoS4L5V5j0Qexoin0OyhkJu7aspm4QTmccS
 iKSMGJwrZylNUPsy29rvvh4FrGsop3ZO4yHGK5Ud/7BZ+qTE1iNQT/ht+CF0CwAhcFxS1VuZQ7l
 fqBxEIU/3bmO9uE0nty2YpmPA/1snum1ETaxbVjCB23r2uIKNNu7zM8riHJTqWHIUQasEtm8eit
 VuqFAFrS299g+boTNCHjXuAicBGxD9zaH20HFKObEC/IBzxkjNhUYFEDYO2Ve7F1itnEiZoKIne
 R1eW3mKINQylMyvf2ZhPd4jtvgrO1PhBEs6dexl7XhARc7PRYl2XFbrbjMMnWarIhQUDZeRFWMZ
 jfzULgP5r5AiOLClyoA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds runtime multi-DTB selection support for Qualcomm
platforms, allowing a single U-Boot image to boot multiple hardware
variants by selecting the appropriate DTB based on the SMEM chip_id.

Since the chip_id is not available during the initial DTB selection,
the selection is repeated once SMEM becomes accessible. Reloading the
DTB unbinds and rebinds devices, including the serial console, so
serial_init() is called to refresh the active console device.

The series also enables MULTI_DTB_FIT and QCOM_DTB_SELECT for Shikra,
allowing a single U-Boot image to support both IQS and CQS variants.

Dependencies:

This series depends on the following patches:
- Shikra soc support patch series [1]
- Smem driver fix [2]

[1] https://lore.kernel.org/u-boot/20261223175542.2916764-1-aswin.murugan@oss.qualcomm.com/
[2] https://lore.kernel.org/u-boot/20261223174507.2908306-1-aswin.murugan@oss.qualcomm.com/

Aswin Murugan (2):
  arm: mach-snapdragon: add runtime multi-DTB selection support
  configs: qcom_shikra: enable multi-DTB support for IQS/CQS variants

 arch/arm/mach-snapdragon/Kconfig           |   9 ++
 arch/arm/mach-snapdragon/Makefile          |   1 +
 arch/arm/mach-snapdragon/board.c           |  21 ++++
 arch/arm/mach-snapdragon/qcom_dtb_select.c | 112 +++++++++++++++++++++
 configs/qcom_shikra_defconfig              |   5 +
 5 files changed, 148 insertions(+)
 create mode 100644 arch/arm/mach-snapdragon/qcom_dtb_select.c

-- 
2.34.1

