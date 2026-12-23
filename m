Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D46606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 17:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tq/P6psA;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HEL+J3Y2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5vSVhN4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8696C40B74;
	Wed, 23 Dec 2026 17:56:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1YUzfqeOmVf7; Wed, 23 Dec 2026 17:56:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 737B240B79
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798048596;
	b=s7F0DNKw7xXOOrBcpzTVjVHFYAOplHXCmPmPvXiN0jozNjfwTlP6wFWZje+8lFL332NK
	 DzHGIZuemfr4Z4UZJhBVfhudUa/7bG+WFkEcY9R54dTJ4oEo520j5P+y+N/N6ZSah28vU
	 4JxjVspk/DuU4G1AK2Y/KPeKIJddqpGsyoHyn2M4ag3HAaB2vV6uZBgq3aK1noSnpbBR7
	 bg9O+9K4GP7b1CaxDRSyG6qGlJsBfpwQnUOEcaNixHxP+XOD131QS7n4YPcKe1Fd8IUde
	 uhJZfJ6K/4kXetRiwPzcomIFntl6KEHIHIpFEKoocCMSQFAEMBwzxGNnCRESO3Dj8QA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798048596;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=yA878kUxQvYb/ewMJUgi1RTltIrIH8UXDzlU5/0bRzk=;
	b=TM1k+ukvdrqxY/vDgcUqAihAr10I3LhwOFYbIjUYAt3R8QFtpeiNU//vmUJAkVW2h1yw
	 E5Xj1XRm1x8srDTvtGdLxhQn8Zkggd9PlMNF2K2IV4+ozJ+DvjXM9O2Gc6cSaCwZ4AhuP
	 sWT8vDBgeh1g5xg8e4a92U/O+MD+/nNQh5L92lQ4rRcWvnbOEyB4OpdtUIdL75+3MMBkx
	 d1+N+d8spY8SotdaPWRIO7oEGxwbHK8KnHUSNmVigR5sQ1ysgdhXyr9/YgD1kzJDju+35
	 1m7qxkTV7G2DfUU3tPr0nRz5NCXgc18X3ksFw4CNZD4mn6Q60WwhA3gIXiLhN4er5hQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HEL+J3Y2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5vSVhN4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798048596;
	bh=yA878kUxQvYb/ewMJUgi1RTltIrIH8UXDzlU5/0bRzk=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=tq/P6psA6ynf5hgkF/YIMJjEgmXy1N67Ey0ovonfBxlq7clHiqMch7mvnKHDSMcJH
	 xAyH62KrDKdNuU8oQ7lGCBeeZfvXWiQR6Wh0symfLiSSn+nKMgk/m2NrcgN+a6QQHX
	 a9egUeVjqDdt9ZQ3G3wBsQlR6U0tGADq7EfSlyNQ6y5DUxK/G2+tPUoz8iXy9jiYe2
	 cZ9RE9LR2q/M0hk2zNBD6LeAqlTBumBBYAs3A6f7ERmxnfXRdfZzYiWnL/HU5JuYMa
	 y7QjrvEzgGUdaf/SGdZMRuB0wEmdTz4m9adhFvI30XFL7MDvhTvQBzXxIttLgvAjI1
	 qfJM/xcbeF/dQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 737B240B79;
	Wed, 23 Dec 2026 17:56:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 55F6C105
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:56:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3C06E40B79
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:56:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kLuj2Vw6_4ZY for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 17:56:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9903940B74
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=HEL+J3Y2; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=f5vSVhN4
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9903940B74
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:56:32 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNFpba12701341
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:56:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=yA878kUxQvYb/ewMJUgi1RTltIrIH8UXDzl
 U5/0bRzk=; b=HEL+J3Y26kIdRlXGmnBbo2n9n2w7myFP49Yr0NHGoJsb4Egwk4M
 q4IIxQ2RwGvO0e2fD7puYAOB8XyHwE0W2hcgHb7t1e1+XO8wdNMWjQlRvBT3nuDZ
 xhR0PmjmGXqnxay9dbcd0o/khCYXi+yyDDaBLIme2dMwIf69j+OA1LMNkuhP4Y7O
 fgwlx1CgB8K+IsKFKyn0ZEP5NxuTHSr25QdPOkZYKcftXJcIng9vvsypCS4fsCAp
 g/CWEkDWggvJMUi7+PtD71OusKaXHFs0u2k9hJFtYnmM5vV/rFbSS2ioj1nprOE0
 721dO9UuaBhd0weFmO+dqfym0/cqGBltG0A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax9pkq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 17:56:31 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-38a9cf1534eso2083328eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 09:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798048590; x=1798653390;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yA878kUxQvYb/ewMJUgi1RTltIrIH8UXDzlU5/0bRzk=;
 b=f5vSVhN4WOycEG5mJzq9SyKejtnEjvVKxDInazWwe1fXqwm3Y62pJZhdSRiufjsE+5
 aDtFtgVgXEIb1GENunatojQDkuZqD8baYRs2mHwRgk+V81Qe70fxw3+d8U/WT8guiR7P
 r6edxu4ZLZqxD4Z/nAIr9lGlatQJzdDjRzqQ5qbcrrN0/w41R4sI0c4ShnkuEK2gtkX/
 is+3T7DomaMDEMIf9t9vtrVPFC+T4ddvJ5+pBw/8YBOAB7/KPnSI87kP0LFwn2IxBdIA
 NUoPC2LcJsKKpO7glIum0Wf7qJqfinrMtfGD5PEhLigZhpBevnhXxHKorLPPx1M+9JCl
 zvSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798048590; x=1798653390;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yA878kUxQvYb/ewMJUgi1RTltIrIH8UXDzlU5/0bRzk=;
 b=By37x60gMrSgzNwkP7v9ltoi5iOyHmkbDgTgyVISx2gFh/mfVyFNNO1iMI/21gRMbs
 3ukX9LZF3gK/xkhH8x3/X4dXgBBqUylIBLbeahJBoEoN98hcFbbWr1zB/fYbfs0FuRxX
 zhrmHnmeFm+eMB9UDF3pSJxHMAPxlejofeNBgadejF5if7rAQ+MTfzjkQ26JB9j9giRs
 KH3UkLGEe3c9XyFMpcmNf9oYdVrvyD9lrxbOi73smV3aBDnE4lAOcvGtHXwMPYko+abu
 rCOXps6zpYTOvhYe4EII6gywoXfEaEeERM8EUW6mfKekH2yOGe7G3IXM97lQTSnogXEZ
 saRg==
X-Forwarded-Encrypted: i=1;
 AL+hErEcS65fOmk3PKxn6u+wExF7NZLsqO2w8oRPAzvRM2xHUneGqL65MciYBrR03Ln5F5PWSsl4vt8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEbJGRfj2Ka+corn445IgRxVCRtTWi7SKGtkXkrd1URRTcr0X89
 TFrkS9fEoHeo2D6KN6QGWD5xhhpFbIaVIpmiKnc47DU0p0ml0WmQpBZkOyf1Cv4wSFOS0Z4YFLl
 FD3uwQAOWfr/0yABveBzjz30TZ633LyTutpr7Y7/SVEveF8resFVzenzT3XwEl4RuAinEekk=
X-Gm-Gg: AZFdTZewfTYbIoI8qmLHCZi/3mTsN2C0NqEA3L/VZftrPvbsjfp65eeiUS6uvmYPhul
 0SANTwUygeNA8xXGXvIsLJ1PbCJioWbrCKSKunfyDPvbALpnIMCzyEsc2+h8G8LXzVYZkPxEPjJ
 ra59/VO6zgUgv0ojnupxOByX0KKl/RCgOkDp4nqrGJ8d5IMi1DSCGoyUOap4L711ebKDLMU83ll
 zKt+eDmzRsk150oDunqMx6TyQUSX0/NyVXEp/BDmJJ5E1bsnxkkKAqurSDhzR2F3trkgfw7io90
 6jmeaLgyV8/BPUjwlFh1B+0x1ALIJHrKvPmcV64+4/88gvaGWtTSCrL3rJUi1ozXO0iYsFJp1EE
 IXEOPyeMD31lll9Jwh9/nn3tuB25sNxLdkW9CypHNcYggeQfre3/R5+lumtaRZiiPnxy+QuBa6w
 Epi6MuryebOukJcWMSg6O7+UJVfEROL0oMSUuTHXNrDD6YwiE5TFv/tFuvYzM2ylRKC1fNXxxKo
 lzSSnk=
X-Received: by 2002:a05:7301:408c:b0:381:5fe2:a079 with SMTP id
 5a478bee46e88-38b181e7731mr9693481eec.1.1798048590179; 
 Wed, 23 Dec 2026 09:56:30 -0800 (PST)
X-Received: by 2002:a05:7301:408c:b0:381:5fe2:a079 with SMTP id
 5a478bee46e88-38b181e7731mr9693437eec.1.1798048589598; 
 Wed, 23 Dec 2026 09:56:29 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38acc1ebbedsm22532321eec.2.2026.12.23.09.56.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 09:56:29 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: casey.connolly@linaro.org, neil.armstrong@linaro.org,
 sumit.garg@kernel.org, trini@konsulko.com,
 aswin.murugan@oss.qualcomm.com, lukma@nabladev.com,
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com,
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de,
 william.bright@imd-tec.com, nikroks@mainlining.org, jbx6244@gmail.com,
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
Subject: [PATCH v8 0/9] arm64: qcom: Add initial support for Shikra SoC
Date: Wed, 23 Dec 2026 23:25:33 +0530
Message-Id: <20261223175542.2916764-1-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: jd3hKQLkV9jm5ho1mrKxvaZrMm3ImkP_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX4ww+o0oN9irw
 W7KtmBLpV5Ra23anSEgICYpomUGkbnu0mFzFu8pQ8gjBWdTLSqj7skhOdUh7lSm+x0VryMD2hdt
 QdY9jSOn5fKK2ml4s5CpeAiD/mzLG1o=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2c0b4f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=gu6fZOg2AAAA:8 a=chitN0GSvW8Ug703j4UA:9
 a=bBxd6f-gb0O0v-kibOvt:22 a=2RSlZUUhi9gRBrsHwhhZ:22
X-Proofpoint-ORIG-GUID: jd3hKQLkV9jm5ho1mrKxvaZrMm3ImkP_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX39sC5ZOyl1D5
 xepdMmxZ7eIMs21x4dQ71To4NNrA7OdVDweJrROe54CoAOinbGSdJwPz27orVKaaJUXklDW/LXx
 Kwn2qqgjc27NejAJTHpwniMzBWbdkl6eKHDp5lhKJr0hxx7pqz2l1Ze1HCgD1vVzdaukNcvNiai
 YNDSOP+AGBJWjiNwMCWLD6Jsh4FbCu9mynwVD54TPZ6f6r3iAV+hB0ldJ0l+6H6tP3N12w1pUOU
 HiyIkT0v0URcUgV5r/kvJZUunHRA3vVQy0/STzzhRs8ITTE3TCxB1IXUDSHamTj8GP3+eNP5i8k
 SqTLOH4jCN9HmA0mBR66sO+u5rVqhZci92/xDAzpVXzKw/QRxxTHatTmglWX7qaXpx9sn0/qU8S
 30FogtQsnwuYNmx5epkJxIUZVoc3lX3G7BcUa2FEDqFentRJRMOiahDcsVqKsI/45H+YkpRH7Pl
 UKiS27e3c8lLfgvV/Rg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230069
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

This series adds initial support for the Qualcomm Shikra SoC in U-Boot,
including clock, pinctrl, SMEM updates, USB and configuration changes
required to enable early boot on Shikra-based platforms.

The series includes:
  - GCC clock driver support
  - Pinctrl driver for Shikra TLMM
  - USB hsphy & ssphy support
  - SMEM update to support higher host count required by Shikra
  - Defconfig updates and Shikra-specific defconfig
  - MAINTAINERS entry for Shikra platforms
  - Documentation for Shikra platform

Dependencies:

USB support depends on the following device-tree commits from
the devicetree-rebasing repository:

- e05887e2aa02 arm64: dts: qcom: shikra: Add support for usb nodes
- 0dae6befad19 arm64: dts: qcom: shikra: Enable USB controllers on
  CQM, CQS, and EVKs

Exit-Gunyah mode support depends on the U-Boot patch series [1].

[1] https://lore.kernel.org/u-boot/20261203212019.1628891-1-tyler.baker@oss.qualcomm.com/

Thanks,
Aswin

Changes in v8:
- clk: shikra: poll the PLL mode register (0x6000/0x7000) for LOCK_DET
  instead of 0x6024/0x7024, matching Linux wait_for_pll().
- clk: shikra: fix off-by-one in the shikra_enable() num_clks bounds check
  so the debug print cannot read past shikra_clks[].
- phy: qusb2: use sm6115_regs_layout (U-Boot's name for Linux's
  msm8996_regs_layout, PORT_TEST1 = 0xb8) and drop autoresume_en.
- phy: qmp-usbc: drop the unused talos_usb3phy_cfg and its clk/vreg lists,
  which triggered -Wunused-const-variable with qcom_defconfig.
- phy: qmp-usbc: wire up vdda-phy/vdda-pll supplies.
- phy: qmp-usbc: correct the commit message - the Kconfig symbol is
  PHY_QCOM_QMP_USBC and the DT uses #phy-cells = <1> - and cite the Linux
  commit edb7772bb3b5 ("phy: qcom: qmp-usbc: Add qmp configuration for
  Shikra") instead of a github master link.
- configs: rename qcom_shikra_iqs_defconfig to qcom_shikra_defconfig and
  update dragonwing.rst.

Link to v7: https://lore.kernel.org/u-boot/20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com/

Changes in v7:
- Squash "clk: qcom: shikra: add USB clock set rate support" [1] into
  the GCC driver patch since USB support is introduced there.
- Update Shikra IQS defconfig to use exit-gunyah.config and
  tfa-optee.config, dropping the duplicate TEE/OP-TEE settings.

[1] https://lore.kernel.org/u-boot/20261116-shikra-usb2-clocks-v1-1-1807bba5f437@oss.qualcomm.com/
Link to v6: https://lore.kernel.org/u-boot/20261124164700.1606518-1-aswin.murugan@oss.qualcomm.com/

Changes in v6:
- use CONFIG_IS_ENABLED() instead of IS_ENABLED() for TCPM check in qcom-qmp-usbc

Link to v5: https://lore.kernel.org/u-boot/20261103134351.3532864-1-aswin.murugan@oss.qualcomm.com/

Changes in v5:
- Use GATE_CLK_POLLED() for CBCR-backed gate clocks that require branch-enable
  polling before use in clock driver.
- Align the Shikra USB3 QMP PHY driver with the upstream Linux
  phy-qcom-qmp-usbc.c driver
- Skip remote hosts beyond SMEM_HOST_COUNT during partition enumeration instead
  of failing in smem driver
- Add MAINTAINERS entry and board documentation for the Shikra IQS board
  enablement patch.

Link to v4: https://lore.kernel.org/u-boot/20261021160916.3894471-1-aswin.murugan@oss.qualcomm.com/

Changes in v4:
- Drop DTS files already present upstream.
- Keep only the IQS board variant defconfig, remove the CQS board variant defconfig.
- Add documentation for the board.

Link to v3: https://marc.info/?l=u-boot&m=178668446732727&w=2

Changes in v3:
- Added USB3 support
- Created defconfigs for IQS & CQS variants
- Added WDT & fastboot configs in the shikra defconfig

Link to v2: https://marc.info/?l=u-boot&m=178595470886921&w=2

Changes in v2:
- Added USB hsphy support
- Ported Shikra dts files from Linux linux-next branch
- Created config fragment for debug UART

Link to v1: https://lore.kernel.org/u-boot/20260615121828.1798789-1-aswin.murugan@oss.qualcomm.com/

Aswin Murugan (9):
  clk: qcom: add GCC clock driver support for shikra SoC
  pinctrl: qcom: add driver for shikra SoC
  phy: qcom: qusb2: add Shikra PHY configuration
  phy: qcom: add QMP USB3 PHY driver for Shikra
  qcom: smem: ignore partition entries with unsupported host IDs
  tools: qcom: mkmbn: add Shikra board mappings
  qcom_defconfig: Enable Shikra clock & USB driver
  configs: qcom: add debug UART config fragment for shikra-evk
  configs: add shikra defconfig, MAINTAINERS and doc for IQS board

 board/qualcomm/MAINTAINERS             |   5 +
 board/qualcomm/debug-shikra-evk.config |   5 +
 configs/qcom_defconfig                 |   2 +
 configs/qcom_shikra_defconfig          |  30 ++
 doc/board/qualcomm/dragonwing.rst      |  16 +-
 drivers/clk/qcom/Kconfig               |   8 +
 drivers/clk/qcom/Makefile              |   1 +
 drivers/clk/qcom/clock-shikra.c        | 363 ++++++++++++++++++
 drivers/phy/qcom/Kconfig               |   7 +
 drivers/phy/qcom/Makefile              |   1 +
 drivers/phy/qcom/phy-qcom-qmp-usbc.c   | 510 +++++++++++++++++++++++++
 drivers/phy/qcom/phy-qcom-qusb2.c      |  13 +
 drivers/pinctrl/qcom/Kconfig           |   8 +
 drivers/pinctrl/qcom/Makefile          |   1 +
 drivers/pinctrl/qcom/pinctrl-shikra.c  | 478 +++++++++++++++++++++++
 drivers/soc/qcom/smem.c                |   5 +-
 tools/qcom/mkmbn/mkmbn.py              |   2 +
 17 files changed, 1449 insertions(+), 6 deletions(-)
 create mode 100644 board/qualcomm/debug-shikra-evk.config
 create mode 100644 configs/qcom_shikra_defconfig
 create mode 100644 drivers/clk/qcom/clock-shikra.c
 create mode 100644 drivers/phy/qcom/phy-qcom-qmp-usbc.c
 create mode 100644 drivers/pinctrl/qcom/pinctrl-shikra.c


base-commit: 904d52b8cc8ae5e7983fc2a328a1fde200702c93
-- 
2.34.1

