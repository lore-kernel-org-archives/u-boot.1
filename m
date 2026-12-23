Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C776606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 18:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YDnLzqbh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATdN/5Bv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C1zRj6kR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AFD71810CB;
	Wed, 23 Dec 2026 18:04:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1BlJGbuQfC6i; Wed, 23 Dec 2026 18:04:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AF95E810C5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798049073;
	b=k+pRwdtGnwZtBJCDRSie68RHqLFi2mXi7VgO2togZZPMzoP16+hrEzG0u85I14bmDHlf
	 KpW8R/iURWhgZBv8HCpbERKR6nsNE0eqla9eAugEIzlXDAskQcy6fN1sXtLpc6my8tHfn
	 mn50lbScj9Y5MllnglT4aS9yFdfAQgGBoEILVpjATvuOzOSrlR6q0V6YtdPrlkG2ZNeXK
	 a9MMIenH7D0fnEGnDlsF2LGClN+fYz5TqctzWvwMUffxUV3qdf5XvSU6u/5u9zpHgW/sp
	 1vLhXR83351ahOyN/VqI2e2Fdq/OetVUsPVlT/Aq0Am/WxWZd5YAm1pRZMwJs6efTCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798049073;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XtI39+amwszGeZ6v+M4o0Vz0gL/XeesrkfH08BLONyI=;
	b=VFh8rvnUs0ZN55c0lnPH6DS3ZG9XwA4Llw0TWAoe/zL3ZvKDdM9FSZgrha1xA+PL1S82
	 zNMzV89+ETEfIkndcsmkIJBB/aYHiISHaPhROUHYTCwOBDoGlDQpgWGZUhN9f2yy0CyjT
	 VwkA9BC/SlWdTTikdYNoKYWMV5lXC5BAkzz+7UOJOj+le4SCbzev1W4/wBtuYmNlC1MIs
	 W+HHVNdKhqAjdv7C2zkTIk13xCei0JJLi/fZfBoBUGxLzRkM60sU2Mvm/lNmVzMjDWnMR
	 BXq3Ajz3a0Htm6baIzjjVMloGi+APo8I/0h3raadesniS/NG4HqYNABLuuT7+Jt2YGg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798049073;
	bh=XtI39+amwszGeZ6v+M4o0Vz0gL/XeesrkfH08BLONyI=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YDnLzqbhofRweN8yeqwGGHjnas7f6SOuntZirqXjzBb+pHB/exP1YJ528E8BONgPM
	 70T0zERJfEDEdESAo1fdjpiKPtxpU4qmkJBsLU/7pjkxiB8QSrbAAgXCQToETHo1+a
	 Wi+cKGyByoxCs45/FXyMxvRIU64skmNYW3KP+5/6Qslj7gZsFwYNs4w0ZMWFuek7cm
	 DbztMm5iODpH3U8ZuGiprMPZ7+M8BNSY31UR5vlHhz5NuH0Ni2xPFJ6eO8zGOoo8Ia
	 ZavhL4reisQO17XV47PJBqruJLpXhk+97rQaCVIgMi4iEcV/hC1M+ABxsK3eSEJ03U
	 9ARzYyzOX7ydQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AF95E810C5;
	Wed, 23 Dec 2026 18:04:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E1B21A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:04:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3D10D60AE4
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:04:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dZIRp85iXyFW for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 18:04:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4520160AFC
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=205.220.180.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.180.131;
 helo=mx0b-0031df01.pphosted.com; envelope-from=aswin.murugan@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com
 header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATdN/5Bv; 
 dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=C1zRj6kR
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4520160AFC
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:04:30 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BNFqBvG2092035
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:04:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=XtI39+amwsz
 GeZ6v+M4o0Vz0gL/XeesrkfH08BLONyI=; b=ATdN/5Bvj7q48maHHdKHLRc4Trm
 b5bE6YXjMZf2BsYgrTGEUmybJA/d4oqePQ8Ay91KwoowolXLK+eP/g6GHWjqYHSw
 H2sj4M1PuEoTfui4aIyValwFEhSUL/2INnjnTH7AQPfjnf5x+1yUY1TJkl/gcWKT
 vB8rutSDLDEqZ0dPe2W2kve4xwY5lZ1cjMVTGwxgaMOUmD0ZpAvbxErtesDBuWIK
 tGVyzWj4qGeS07nlbnxMjwU+NhfB7wWmAtGFu7Y8iSh3Ol7b3pEbRM9gV/xI5Vfq
 JyHAp4Gyzh7WOGhCVtyWD30p6NpnNrpIThfZTRd0HViifEW84h+YFRLuvUQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1t9c4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 18:04:29 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-383ec96a7deso3815393eec.1
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798049068; x=1798653868;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XtI39+amwszGeZ6v+M4o0Vz0gL/XeesrkfH08BLONyI=;
 b=C1zRj6kR7m1bJ6D045BenCy4a97j8d7CSE/0MCsQIPUXpA6iPy5toLcWhacm7FSuY9
 rhzgDc/6E63zF/JwBBkMW0TgU5q+sDS+1N7vGRgZRSwx2VxVyk5/Y1zm8YBsq10eFOvO
 ZNAbpZuQ0CPWmzAoBcE7A8g97SS5m9MCThYv38SayucGJbWD4g6/uvUkLlMAJXC0YkEX
 E3TuP8N6SKzMSaMP0y6nTLjHxmPFVt4LqixztdjXgEDKNlk6dT4AjEilPO6ngtAhDec/
 tgwQcxgfAEDe0CVL+0KmDpaYWYktwPtJ9wrUT88JkRoe2m0gS52jgzLkA4nDwU4YdnT2
 jfBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798049068; x=1798653868;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=XtI39+amwszGeZ6v+M4o0Vz0gL/XeesrkfH08BLONyI=;
 b=wTNFQd4DbfNiZ1zI/qwIMMwa9vJMwGxxEySt2CaMez+Yi27Epar2xI+yj0lF17WvP3
 fLcXuUUTyFlILcRz36e6jHYbofW/t9JEbD+QRp/BXMooBzpkcedIRF5GS7+Eo0fdxsIF
 fW+Tee15GIb2uO+l6BYfZmqXIJbYKcaNsbJFJEqxdG3WrwsApEfZwgmdBzDqnyxKdyVV
 7Co5LgPaI5H28qMlsoW+93t6guJB0HNS/5GJYFTMTbbScHr32H6VS5wM1X23U1resx+K
 fP3TrRv6hgoN83+kBd6z9EVtgjIb+2mtPfPu0Rr9z/hWrNoAbUehrkXEYE93fCqylGLW
 wdrA==
X-Forwarded-Encrypted: i=1;
 AL+hErFhb05fFz9oQvZdTEbVagIxgoaBBrhFnCVhMVyJVEptIazc+AMhIfx6LNkyCPFKFOTcpiBVcHo=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFhlMSIDUg6TKB/C9H3iapUzYdvQb2kVCDWDM4UvPfO6lbwQTBu
 0cswGZ6oBCr3ubWVQP38okvDAYHK53UVkBQn1WicFyqkn3sP6r3bO7UAMHJZx6LXBCrzExVPGHM
 f1pt92Ah3SNCYARYGGz94hKBfb8C4ycydVShlDEx5cGLMh5EmrJy7B5U7ezjvvVdpsD2aae8=
X-Gm-Gg: AZFdTZcWlz7zLe6bDzKzvnmfDXzN7QlCBpyRhkfQzMgC0JLsFYcXLLpVAM1I9m1nz0m
 VSNxv76Gy7/39dyK+r7gAWM8If7Dz9lg9hDsk6jORxABTqojv6rT27GtRkYXZfzoNOcZQoIcepZ
 H2+9eT7zkt2PQAOMG/Ir3UvkVFdE8Jh2BFRsF1D0eZDIEHULAdvTXCM/PakYVC3kO4tYILXVX9X
 WJiIFmo5U3pCiNU3J8k0nFRS5O3xaLpg3dZcg3XRJVxXWl8khYHwsDgy6Kyu2CuuQfRoCEXNbuY
 ZGrBDVH0gzID5LR4VPH9jZryOx16JCryHcQ1RaovetyYF9+cFbCXQi1cZwpUmUFP5Cr8X334hVN
 hlKh3gMEQXmrbvc8XW2aDTXJ21eAN76O/4q5XUoUmUbvKDnqRgrZHqnus2lPoo3AO6a+8U673Ak
 KSiBHp7AQyWNtGRNoPZM2tOGVQ1QVmtmCmg4erc2icf33+NfvqHcbPi0tm18LwRlnknmcIaiafF
 xkAiiI=
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id
 5a478bee46e88-38d19f9e322mr511788eec.23.1798049067795; 
 Wed, 23 Dec 2026 10:04:27 -0800 (PST)
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id
 5a478bee46e88-38d19f9e322mr511739eec.23.1798049067215; 
 Wed, 23 Dec 2026 10:04:27 -0800 (PST)
Received: from hu-aswinm-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm43882841eec.20.2026.12.23.10.04.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 10:04:26 -0800 (PST)
From: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, casey.connolly@linaro.org,
 neil.armstrong@linaro.org, sumit.garg@kernel.org,
 aswin.murugan@oss.qualcomm.com, Michael.Srba@seznam.cz,
 balaji.selvanathan@oss.qualcomm.com, u-boot-qcom@groups.io,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v2 1/2] arm: mach-snapdragon: add runtime multi-DTB selection
 support
Date: Wed, 23 Dec 2026 23:34:11 +0530
Message-Id: <20261223180412.2920129-2-aswin.murugan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223180412.2920129-1-aswin.murugan@oss.qualcomm.com>
References: <20261223180412.2920129-1-aswin.murugan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: fRf8fnOs_yIo42rz3TTsPm2eywY59aXq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX1hdnDKih3itZ
 WIVGjzN/qYrPz6nouuErEnylbAO3oZFfefFprNzL5XNGetnqGarHoYldx0pSIy3PNfS5MDzdZJO
 KXXAw+Ej6rxwXvnsXvyM7usY2x/E05Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX2+VwUDGgkGMh
 e+RyFIAGEfoK2bsW6cPD6pk61DFm7ZbxzrGjzFLdaEls8m7jFOUm1aDXfG9aNLlPqa049SvnIFj
 eqzoO/1De/Fq7VEqARGMEuMjrQ/5OGzJ/sN+PN4cYD+0CtC7+I7gKp5C6FcqTM97TIs8AO2OBTG
 dyXRAlqidO9RAJCy9+910FnivtQ5uKwRbg8tIPJW89HQMiAa7tsXUqZ27+V8nAPowkYTLJwY29K
 gITsORY4gsS56Z5FiZoiUYPYEfx/ttD5h7xFtG6AAM0nlHhkP54db6P9JE8PwXEyOXBH/bJt6WY
 aBWkApSRb8FzNt4ZNm6x5GkUNHPmMXuqlOARoH06+0n2P4Qpcp5wD+WFogGIHKnpv8NzoYBI1XH
 DJGCEd6C4+tbJSyoQeFXNMqknWylMg8VB9KDT8vNLE6XnX2qdkOImKeGxTOB461XJj7h/FbKCix
 tnYFBnbLMNQ7dCDqtng==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2c0d2d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=3FDjdt5E7QzvF7avfSsA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: fRf8fnOs_yIo42rz3TTsPm2eywY59aXq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some Qualcomm boards use a single U-Boot binary for multiple hardware
variants and require DTB selection based on the SMEM chip_id.

Add embedded_dtb_select() and board_fit_config_name_match() to select
the appropriate DTB from a CONFIG_MULTI_DTB_FIT image. Since chip_id
is not available during the initial selection pass, DTB selection is
re-run once SMEM becomes accessible.

The DT reload unbinds and rebinds devices, including the active serial
console, leaving gd->cur_serial_dev stale. Re-run serial_init() after
a successful DTB reselection to refresh the console device.

Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
---
 arch/arm/mach-snapdragon/Kconfig           |   9 ++
 arch/arm/mach-snapdragon/Makefile          |   1 +
 arch/arm/mach-snapdragon/board.c           |  21 ++++
 arch/arm/mach-snapdragon/qcom_dtb_select.c | 112 +++++++++++++++++++++
 4 files changed, 143 insertions(+)
 create mode 100644 arch/arm/mach-snapdragon/qcom_dtb_select.c

diff --git a/arch/arm/mach-snapdragon/Kconfig b/arch/arm/mach-snapdragon/Kconfig
index 2c182c7b974..6c6fbb34b93 100644
--- a/arch/arm/mach-snapdragon/Kconfig
+++ b/arch/arm/mach-snapdragon/Kconfig
@@ -59,6 +59,15 @@ config QCOM_GENERATE_MBN
 	  New platforms can be added to tools/qcom/mkmbn/mkmbn.py if they aren't already
 	  supported.
 
+config QCOM_DTB_SELECT
+	bool "Qualcomm board-variant DTB selection for U-Boot proper"
+	depends on MULTI_DTB_FIT
+	select QCOM_SMEM
+	help
+	  Selects the correct DTB at runtime for boards that ship multiple
+	  hardware variants from a single U-Boot-proper binary, based on an
+	  SMEM chip_id. Add new boards to the table in qcom_dtb_select.c.
+
 choice
 	prompt "Qualcomm boot0.h workaround"
 	optional
diff --git a/arch/arm/mach-snapdragon/Makefile b/arch/arm/mach-snapdragon/Makefile
index 2360b7c658e..88dc5b992bb 100644
--- a/arch/arm/mach-snapdragon/Makefile
+++ b/arch/arm/mach-snapdragon/Makefile
@@ -10,6 +10,7 @@ obj-y += board_spl.o
 else
 obj-y += board.o
 obj-$(CONFIG_EFI_HAVE_CAPSULE_SUPPORT) += capsule_update.o
+obj-$(CONFIG_QCOM_DTB_SELECT) += qcom_dtb_select.o
 endif
 
 obj-$(CONFIG_OF_LIVE) += of_fixup.o
diff --git a/arch/arm/mach-snapdragon/board.c b/arch/arm/mach-snapdragon/board.c
index d100315387a..af33df1abf1 100644
--- a/arch/arm/mach-snapdragon/board.c
+++ b/arch/arm/mach-snapdragon/board.c
@@ -11,9 +11,11 @@
 #define pr_fmt(fmt) "QCOM: " fmt
 
 #include <asm/psci.h>
+#include <boot_fit.h>
 #include <dm/ofnode.h>
 #include <env.h>
 #include <fdt_support.h>
+#include <fdtdec.h>
 #include <init.h>
 #include <linux/arm-smccc.h>
 #include <linux/errno.h>
@@ -86,6 +88,25 @@ int board_fdt_blob_setup(void **fdtp)
 	int ret = -ENODATA;
 
 	internal_fdt = (struct fdt_header *)*fdtp;
+
+	/*
+	 * Resolve the appended FIT now - fdt_check_header() can't tell a FIT
+	 * from a real DTB, and qcom_parse_memory() below would panic on one.
+	 * The real variant needs SMEM, which isn't usable yet, so this just
+	 * resolves to the FIT's default config; embedded_dtb_select() picks
+	 * the real variant later once SMEM is up. Save the raw FIT pointer
+	 * ourselves since setup_multi_dtb_fit() never runs on it.
+	 */
+	if (CONFIG_IS_ENABLED(MULTI_DTB_FIT)) {
+		void *dtb = locate_dtb_in_fit(internal_fdt);
+
+		if (dtb) {
+			gd_set_multi_dtb_fit(internal_fdt);
+			internal_fdt = dtb;
+			gd->fdt_blob = dtb;
+		}
+	}
+
 	external_fdt = (struct fdt_header *)get_prev_bl_fdt_addr();
 	external_valid = external_fdt && !fdt_check_header(external_fdt);
 	internal_valid = !fdt_check_header(internal_fdt);
diff --git a/arch/arm/mach-snapdragon/qcom_dtb_select.c b/arch/arm/mach-snapdragon/qcom_dtb_select.c
new file mode 100644
index 00000000000..2953d540ab6
--- /dev/null
+++ b/arch/arm/mach-snapdragon/qcom_dtb_select.c
@@ -0,0 +1,112 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Qualcomm board-variant DTB selection for U-Boot.
+ *
+ * Selects the matching DTB from a CONFIG_MULTI_DTB_FIT image based on an
+ * SMEM chip_id. Add new boards to qcom_dtb_variants[] below.
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. All rights reserved.
+ */
+
+#include <dm.h>
+#include <fdtdec.h>
+#include <init.h>
+#include <log.h>
+#include <serial.h>
+#include <asm/byteorder.h>
+#include <dm/root.h>
+#include <linux/errno.h>
+#include <linux/err.h>
+#include <linux/kernel.h>
+#include <linux/string.h>
+#include <soc/qcom/smem.h>
+#include <soc/qcom/socinfo.h>
+
+DECLARE_GLOBAL_DATA_PTR;
+
+struct qcom_dtb_variant {
+	u32 chip_id;
+	const char *of_name;
+};
+
+static const struct qcom_dtb_variant qcom_dtb_variants[] = {
+	{ 0x2f7, "shikra-iqs-evk" },
+	{ 0x2f6, "shikra-cqs-evk" },
+};
+
+static int qcom_dtb_select_get_chip_id(u32 *chip_id)
+{
+	struct socinfo *soc_info;
+	size_t size;
+
+	qcom_smem_init();
+
+	soc_info = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_HW_SW_BUILD_ID, &size);
+	if (IS_ERR_OR_NULL(soc_info)) {
+		/*
+		 * Expected on the first pass, before SMEM is usable
+		 */
+		log_debug("qcom_dtb_select: failed to get SOC info from SMEM (err=%ld)\n",
+			  PTR_ERR(soc_info));
+		return -ENODEV;
+	}
+
+	*chip_id = le32_to_cpu(soc_info->id) & 0xffff;
+
+	return 0;
+}
+
+int board_fit_config_name_match(const char *name)
+{
+	u32 chip_id;
+	int ret, i;
+
+	ret = qcom_dtb_select_get_chip_id(&chip_id);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < ARRAY_SIZE(qcom_dtb_variants); i++) {
+		if (chip_id == qcom_dtb_variants[i].chip_id) {
+			if (strcmp(name, qcom_dtb_variants[i].of_name))
+				return -EINVAL;
+
+			log_info("qcom_dtb_select: selected %s (chip_id=0x%x)\n",
+				 qcom_dtb_variants[i].of_name, chip_id);
+			return 0;
+		}
+	}
+
+	log_warning("qcom_dtb_select: unrecognized chip_id 0x%x\n", chip_id);
+	return -EINVAL;
+}
+
+/*
+ * Re-run DTB matching now that gd->fdt_blob is a resolved DTB (set by
+ * board_fdt_blob_setup()), so SMEM is usable, unlike on the first pass.
+ */
+#if CONFIG_IS_ENABLED(DTB_RESELECT)
+int embedded_dtb_select(void)
+{
+	int ret, rescan;
+	bool serial_was_ready = gd->flags & GD_FLG_SERIAL_READY;
+
+	ret = fdtdec_resetup(&rescan);
+	if (!ret && rescan) {
+		dm_uninit();
+		dm_init_and_scan(true);
+
+		/*
+		 * dm_uninit() just unbound the cached console device,
+		 * leaving gd->cur_serial_dev dangling; without reinit,
+		 * printf()/log_*() after this point corrupts or hangs.
+		 */
+		if (serial_was_ready) {
+			gd->flags &= ~GD_FLG_SERIAL_READY;
+			serial_init();
+		}
+	}
+
+	return 0;
+}
+#endif
+
-- 
2.34.1

