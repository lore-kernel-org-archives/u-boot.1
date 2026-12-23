Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74F2606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 18:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=noDTOONr;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f9H6z62L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QC+2qmqg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C2A3140BA3;
	Wed, 23 Dec 2026 18:04:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FYmH5cb4d4MX; Wed, 23 Dec 2026 18:04:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A63F340B87
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798049076;
	b=lQBPmHz3mPOrWzkA4tUeY7kI0FomtDphbcpEgtEOBJQpW7JfRR2D1sfc66y1WyQXnWnz
	 wKoTeAHoJi4XCcanm3lAhz+ClFORHxRWRYB7470Y33Vv1VBwkkHQ4s8hxtZWb4B2+CJPA
	 5/0ylbe6v0b6ocuf3xHRvC44dTLy/rGfQCnmXLPLumKa5xwny3xYZfm9IjyuUwlSqFLPR
	 dEtL90XukegvcVBNU1Ca48KGDuxEJAcxlWHct9kB7w//+O7fzGoydx5bsv8F3z+/c+cbk
	 YXYOLmzcFIJzW7CesgUpssDlajJOge/zqjg8j2gYMlPSX/lvN6gOnvgwSZhpDR1zRyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798049076;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6lhopTZDNPQOkeJsad8d4+bjqRqVBtwCSuJ6kWo1Iag=;
	b=WevKCoYriP6NnM96qSY2+SuA9Dlq7NFvcoxN/J19fIA9lf9wauDYdbau3pbGYdTVhUck
	 hp/0uCFe6TDwQWxM3hvQt0Ki340hFZVyZ0uUddN7FuoeinFR2IBDrcqb/mtE8P/GOAF/1
	 Lss2yGqzwdvg746fbncfNYpYtlO4OfO7AuD+4+fx1tOxDJDmodw+c1CIuKNHll0OjPpl4
	 eYusWJj95PqFGgMP/rJb5Vq8o0ZOSQS0bsCmd+jjgnp87zss3JtvK0eOI2QKqSD8QvxHc
	 HqtQUDp7+KZ+/+cv1Jab6yOpMJTatgMfVbGQ6DufnHSPk/qNW6iwxNEtwVNlCDLMFDg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798049076;
	bh=6lhopTZDNPQOkeJsad8d4+bjqRqVBtwCSuJ6kWo1Iag=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=noDTOONr+dsdp0qk9PaiMmsF6fBS4UdgAamZYbkYqlSz1w7gg8Qt1IwFCEp8XyBhd
	 jTFemswO1H+ZbzH8CG/pjPjWVQ76wxeMUMJeSX+IxqTuvf/05TYnVIvet5xvwe1DuP
	 lbFudZQsE+iOt7SvN716Oyny7Og3qyYi0Hw0H561sdObwa9ALiMgSGlLErDvxwawkZ
	 55ZfLyZXHx61uTuzbM8n/G9fso70Gd5GxeNAGBB0WepRLuPsQBzS1yq82A30l1geXh
	 aHcjP0UrmsSzIbncvyvd5WrqaG4aMPrxIJ6xdSJPCM4ttrewi3ogMdAbYp2rTg8l5F
	 MppJBXQf6GmFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A63F340B87;
	Wed, 23 Dec 2026 18:04:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 492E51A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:04:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 46A9A60AFC
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:04:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RMWjuVUnEHNF for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 18:04:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8123A60AE4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=f9H6z62L; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=QC+2qmqg
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8123A60AE4
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:04:33 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNFpbMO2701344
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:04:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=6lhopTZDNPQ
 OkeJsad8d4+bjqRqVBtwCSuJ6kWo1Iag=; b=f9H6z62L2YUSadCE9Hfiw37ORoM
 lkn0+5TAedIwLVuntPTCAkLN1pqIgkqwHT/AVw7SzSV2otTuYzcRfxAMqYIea0ut
 tKTfzFjnnXjBo3DX/J6m5O3jkj1MdInfuUyftG7KCQWg4xBV4ovLafWkW9tKpZpX
 5sJy7FbEKPnB0UNdNwOyUkAWS5ZEr/kQwSMaZAOQI+m53L5WmSxyC7nqi4UwuyUf
 JshhjcHzh71L8YUwSW0Qp6kmK+hql00QfqluxTFJFi0UrEt0BGgQAQwl0D2pzh0N
 Nu4+4ln5abEBXq7g5pLlirfy8tKZrs1F3fEI92yWJjfF8VYWoYpW6fyTZbA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax9qed-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:04:32 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-38acecf9349so5312812eec.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798049072; x=1798653872;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6lhopTZDNPQOkeJsad8d4+bjqRqVBtwCSuJ6kWo1Iag=;
 b=QC+2qmqgg1ZPDbdaQ1yEXydO/+LOB3jDWrfi6ftSjCbFOriRoMbp9s8kZsVlk6FdUq
 aqYsHsubDiSHo9a1e8ixBgnP/e6YHQDdFt2UKW0EbYR+JmiEzwOU0ChDAFfq0JYddZzc
 ZK2sV7RyZJB1T+ho+MmCTAZBYSBMSVT8coPGTzr9yF8OK0MXtumb1aSzoGFKsxe93JqU
 D5v32DmunPvFJFWt16UPXoFmxmyf1ApTtZIl7igoCcyJjvKnuQZ7IZp5gQY1QnV9WL3x
 NLu1B/JWO3ZM8hYHhRhin3UYIAxAuqsAUUu4VVRaZXrSumH1j0RfQQfXluDhVB5HZYDp
 P90w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798049072; x=1798653872;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=6lhopTZDNPQOkeJsad8d4+bjqRqVBtwCSuJ6kWo1Iag=;
 b=0asJjlhlLLYneL4rSlQVHhADM6AgGvKZc98w5QIchzJt9TfXsOeO9AhO8smHNCd0u7
 qawp4QGmisoe/fQ5b6sVunPmeRpZ9flYAucf4gkDtStuU8+wz4FAzC9rdvJYK903CseM
 oXc6FSD1npsWPB7onB4J/TtmykvBPiNfhYE5aBTYbjj9A1tXvcJ2duBNcPAGyAL03xKJ
 HjAP9rbeMPuv4X5n3nnfpewx4Lw1e5yeHokS1BbeqASGiLGHUtL+cNYdELZKM5x+aBEN
 O5kexCY/71Q2IbCnH0XLBJv5hNfyYatqNXcYMm9DbxOJSaZP5QkrSSpFzGyrLyekCXPn
 TPEA==
X-Forwarded-Encrypted: i=1;
 AL+hErF2T+VxOK4f11uPrw2XQssuPInNSoARnYg4m+HD65+29np+vaYu7afHEQUzj/rLFTkMAEV2lrI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHKc2EiadWyqRBCU1RwvjYrkHcslmTJYXT5knBV/xNGQ6TQ6Nj4
 aRxqnkdGzOAQJX8tfQTXgdYbanGwLG3Ezj+yokYYPKHzpeyAPAGy2P3CvoSHOQLlNt6y9q2UYF8
 VfXjZ5a6PybJx2AW+FDCAxe+/uE2iZfNRuCAGp3DftoZOE0ZsrPPGFT+efIOa0VofuRgMY9Y=
X-Gm-Gg: AZFdTZddgKthLcIDoRoZ/grTcQMXhEmK6XD37EAMBvH/HpHyuuTX0CCVX+AiZhbBV5y
 SzgxhaWP5+grnMb7wEgBcVY0ZwtNP0rmAXfnBNhAUJ4y8piZK8+D2Y6eVB00J8kOXu04JjpKc8Z
 hlv/PteX5wUrB37MnLpwrheEl/qSn9xqsZgH7lY7kbgUJkB3SzPCgDU0vEx+Ta7SXkcnHJVqk/y
 Ag99vyklT2irtIdxn0HqRmKOaAQUVD1dta0ydTvua9wgrOK9+4WY9q+RIo1TzDPdafrBQXV5gSh
 rf3Z5ngpuI/kU7/Eq0/9EYg7iUZoFMvq6vc35NGyjTQKTH8M/Ab6kjRfwLGFLmQg3WRG6k5uFH3
 xBycAEaTPIhxY9EIUi/6KqKvZFQ65ohMg4HaKUI07KTgOyp6Qlss104K3YtmRAwLw5bmJqX8RgE
 K5fZRcKfRUomCT89oKnkjU+bwENUQZSE5AaxXiO7XdMREzadS7wAwEGEq+2AKG0sb8qcTtyu0jX
 UL5uYM=
X-Received: by 2002:a05:7300:df02:b0:38a:b414:e20a with SMTP id
 5a478bee46e88-38b278d04fbmr8475117eec.22.1798049071642; 
 Wed, 23 Dec 2026 10:04:31 -0800 (PST)
X-Received: by 2002:a05:7300:df02:b0:38a:b414:e20a with SMTP id
 5a478bee46e88-38b278d04fbmr8475072eec.22.1798049071096; 
 Wed, 23 Dec 2026 10:04:31 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm43882841eec.20.2026.12.23.10.04.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 10:04:30 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, casey.connolly@linaro.org,
 neil.armstrong@linaro.org, sumit.garg@kernel.org,
 aswin.murugan@oss.qualcomm.com, Michael.Srba@seznam.cz,
 balaji.selvanathan@oss.qualcomm.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v2 2/2] configs: qcom_shikra: enable multi-DTB support for
 IQS/CQS variants
Date: Wed, 23 Dec 2026 23:34:12 +0530
Message-Id: <20261223180412.2920129-3-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223180412.2920129-1-aswin.murugan@oss.qualcomm.com>
References: <20261223180412.2920129-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: c3dMOPyWGwmJ16Q_vKrAry-26AXVkabr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX2ODIZwjK2Meu
 9HpTM7KcilGE41FMNL631yHkF4naVJw5yzQHXU3FORLeQZ2YMGLD1Rhc3+AThtSX6GowI5X4rsl
 i1d4VWj1rjlH6lTUy0I3ot2RsmmYqvM=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2c0d30 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=g5VMnlzbKflbjw5y3rwA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: c3dMOPyWGwmJ16Q_vKrAry-26AXVkabr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfXzzYy/C4YNh+L
 JZmfPBLPj3u2q9lNfnGqCQAq/GoAFIumH9O6Q+8luNwO13pEEU8oAnTuo/WWGN8a3W5MNgwV3+F
 39O7rAN63tv4Ji1Nxki5t64/iS96jYrRzO5YvQQ+sqK5HPCEzpw0kwNALtpCBA98KTsgfzVCuUL
 rB3/+9rPQD0Sxgq97T7K6/lIVidb8dsfHPvBqJYXvCA5Af9y2IrC/OEB9uAA/nBK85yIGEFfbSt
 HSJBwWfUW6x8BaWAy8WimF0i6iguqkzTayEuDC2S0JGgMcPSO6ChfNGx+FjX12cj0L3y5aXSyZk
 /XYf+iP1l7wPfG27iVZ+c7EzXGHFZOdlanvAcHxFwH3FU2kuskXDUi7RviFGKAruRBa6/zaufK4
 olti/rMMXqwWLLWT0WLO3mRMhSSuQoIw+VVoFMmRnvzF6zdlObDhanEkQb/pJQjUAJDraU9fsmM
 y+dVJkMeg1lXJFXE/Mg==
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable MULTI_DTB_FIT and QCOM_DTB_SELECT so a single U-Boot image can
boot both Shikra IQS and CQS variants, selecting the appropriate DTB
at runtime based on the SMEM chip_id.

Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 configs/qcom_shikra_defconfig | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/configs/qcom_shikra_defconfig b/configs/qcom_shikra_defconfig
index 7b6f6d49bad..4459b72e518 100644
--- a/configs/qcom_shikra_defconfig
+++ b/configs/qcom_shikra_defconfig
@@ -9,6 +9,11 @@ CONFIG_ARM=y
 
 CONFIG_DEFAULT_DEVICE_TREE="qcom/shikra-iqs-evk"
 
+CONFIG_MULTI_DTB_FIT=y
+CONFIG_OF_LIST="qcom/shikra-iqs-evk qcom/shikra-cqs-evk"
+CONFIG_QCOM_DTB_SELECT=y
+CONFIG_DTB_RESELECT=y
+
 # Address where U-Boot will be loaded on this board
 CONFIG_TEXT_BASE=0x9f400000
 CONFIG_QCOM_GENERATE_MBN=y
-- 
2.34.1

