Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9178A606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 15:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H13fMV77;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=VQLzcpG5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6558B60687;
	Wed, 23 Dec 2026 15:23:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 86HFKMsCywt2; Wed, 23 Dec 2026 15:23:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BCD6D60AAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798039382;
	b=oaiD6l2t/DGySixrq77NZrRKjC90qitydoIoSURJaG+2tIgFkgdafVAYJ94okxGwvKmn
	 OVRAdt4/FgGsNydgJqlGgwKoFJLBD8+ChH4Qlm4QEGG2kD8KCBmxFLu8beby29Ny1yPft
	 KdVP6cqM8PrfXV5yI8e2+7ks/lCvOl1yK/3BQkWJh44EoSaAP7IXh/aJAMnv2HHxSHVjg
	 75hpzmhFraZWFwZmKjX8h3zi1hUFEsgGd50ofcM5kl016N4MQlkKdxlpdrLItb8V0ct5b
	 heLNohVmre8KHA16ZrxWi2L7zO+aPA5HtHstWf3GORYSND9o4fEkRSAqwTOLggTi+vg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798039382;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vns2ZMHrGuZXmxOJfCJvGYw6ze2AjEufKZ0zFQLnOh4=;
	b=qnVSuC5ZpO74Rk8k1dPnz7KIPd4xoaFJXSPerY8+eaLoSd2//bJzy5Hq9/NNl16iLQ8M
	 tP3xJ+AQvTlRF9tjFcsO5/S1ONferU8FgroRHjB/aN0aBBU9DLE+Gs9wGrz+KGHDyttW2
	 BJ+yv4EUDzLAmM8CYt5juDiSN9yhdd1PqGWB/e/eWQTJAcWzgH3A9/NZjLKizuyFNX6sc
	 2YQ3bGTZFesaxXdhM3UuAJ5BByORxJyKDCtusdUjuL+dUmydJa1e0UE3/Lt0Sd1jL5L91
	 mofJRTcN9LlzkocCuvkVLSlKn6xuatMWB9koU/H/wPSU3HLq7VLq1WjlFTEurvBd6JQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798039382;
	bh=vns2ZMHrGuZXmxOJfCJvGYw6ze2AjEufKZ0zFQLnOh4=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=H13fMV77kLrhmMO61+DSoi59HjyPlz6QpQtkN4diPWU76bJA0GvLmjO2b8LaBsl+5
	 Ct/mOZlplBUwaCEpw1f+ry6Rbj3YzfK7l/UjE/kKahIWbK9BZcmZslZ+vg+lpdS0aq
	 0c5B4G+AvpVCfW0NYjZAm17JNoG894t9Ddh/0FGLSifIlamQjrSGOQIud4GbKcGhnM
	 BA6G1nVEflmrwdDmTjhPzvOo+Z2VMiIDUGn6AifcCcaMNitxbfezQqag0UZW6B2/SI
	 MS+WZIsBHcBimHjNF02QQF9mwQhaTuJq1O3bsCsnn7LEZOdgS7WPRuwiMeCNbsDfxs
	 1fFUwlowOkCCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BCD6D60AAA;
	Wed, 23 Dec 2026 15:23:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id ADD3E22D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:23:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 93580406CF
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:23:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8dGxIDTwGNbt for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 15:23:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BEF0B404EB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=VQLzcpG5
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BEF0B404EB
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:23:00 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-86662cef137so980813a34.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798039379; x=1798644179;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vns2ZMHrGuZXmxOJfCJvGYw6ze2AjEufKZ0zFQLnOh4=;
 b=VQLzcpG5YECH3sYmEmmSWXAnISBDew/SR1nUjl3KVN6GrTcepr6CEPoW5X7y12r/CN
 HX75DzCRgV/KnqBVNlq2MzwzvhaNd7zYx1TCdc6TMUN/PjPts2KbBHefgvquJMRtemWR
 5wWHzzNvsq6j475bgDDfyOKQROX+bZ3DV21K4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798039379; x=1798644179;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vns2ZMHrGuZXmxOJfCJvGYw6ze2AjEufKZ0zFQLnOh4=;
 b=CPFL/N4G+9PmhPQGoiCUgv+W3ObDEfMaPFL008ka9957tdoXYA2mT6r+qTX+B2HjDX
 MEDiCCQBijwLqox8aI2MAuD4vUWoTBTlF93dMhtIjLn0q9mVBj1s2F4UA5MsycXRMsyG
 a7xji+n6mjsL8TD4WDleQ/zXDoxhe/h/fHeu8CCGFRGaMPuA6EX8JiLBPo0fVIzxshbE
 pDlT/FFEQ4jqHrhx4SgFb/kRLhNB3TI4IMs6YUhvhT/Iq6QsgaCnm6qV+rHrG1Fv1Mfz
 hbh8nHQoso3wRft1ty7W5794tCVzlwM52FPvW76aP2TpnZAc4YhMvON2ZYK1OqKiLIf/
 LGFw==
X-Gm-Message-State: AB4q+uFR6xqbZA3e6i6DQtrU6Z4RhyJOzkhRWW+HhhW5MozRWi+TmtFr
 exYcQfr8Z81KIvwNbKpV4EIEyVnP3iUl16DGpopanT8CtiDysb8Ja+/kxpUqhT5JaTWk4tp+uF2
 igPA5Fyxb+A==
X-Gm-Gg: AZFdTZcOdHeqAZ45bVVLVmYjyZMhKd/zs1Y5iuWBsEK+Tj/zn6PRySxrJsV4UJKw3KK
 GZydZRK4O8TEEtrsbshKlUa7WeUebVH+Sv+orq2OVTRpWE4i6C/120xBmhSp0IbQovzr1QzTYEb
 sbFBwlCpi+PzJkezcapkTGqXR/XCik72w2Oj4lv3rQiLy15zrq5Lc7fHoKZ6VCTl/z1Lt/u0JFB
 B1LP8GK4XUzQvSNav4g7y1tQV0PsNlih6xdCU8AEcSwuV1HrlKRG4w1xc2lgrubXsYoaRH3u6xH
 OTppyf4n1MKz1vgJD2Z19VskQdB86KF3szxy1VXD8CfyAr9dffx4yq+/MkfW8nqGJGV79vd04B+
 WJ/jKk6DTHSCbnugMo094y6ZANhRCUf4Cg6V8WAe0J8DacrD1yhARfa7N94F/60GjpaBT6g+qV9
 X1/Dn2I+EIn5/lSB8ba2GpcP2qL4fK05RRIOecFnEGUBsPmhe7NL4sjAmgKK4fNlEbzMA0+eyNd
 sr3ZCK5Q79aubxT7KMbxH6GPyie86ADx9cw02Ycl9t5h6dC+cl63xMH9Xl5EgerFZ+hkWnB815i
 74qIEBktbHiOASq0GlFOQ/3IVoqbZIN//WWfFdZVD9RdeBo7sFOX2Xcs7wgDZWiD8274TlOIq9C
 XodwX8nFDyUXqyY0UfmSLKdIJL45W6CGRC4IO6e6p4JnYoJmdtrS5zmODBixClqyEAAhDvayy5J
 nojkph65Uyt7zenajmea9Avh5Kf/V6TOkXfUpnFufsTEMZl7YR9V3/PRicfKCC5OO/QpAuoL41b
 STZ
X-Received: by 2002:a05:6830:3150:b0:866:6e3a:c7ff with SMTP id
 46e09a7af769-86683d78009mr4601292a34.0.1798039379217; 
 Wed, 23 Dec 2026 07:22:59 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8665440a4desm13490029a34.19.2026.12.23.07.22.58
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:22:58 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Subject: [PATCH] doc: Update docutils version for building
Date: Wed, 23 Dec 2026 09:22:57 -0600
Message-ID: <20261223152257.1144829-1-trini@konsulko.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

The GitHub dependabot tool has reported a "high" and a "moderate" level
bug with this package. Update to the patched version.

Signed-off-by: Tom Rini <trini@konsulko.com>
---
 doc/sphinx/requirements.txt | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/sphinx/requirements.txt b/doc/sphinx/requirements.txt
index 5b8d0143eeda..ec7a129f07c3 100644
--- a/doc/sphinx/requirements.txt
+++ b/doc/sphinx/requirements.txt
@@ -2,7 +2,7 @@ alabaster==1.0.0
 babel==2.16.0
 certifi==2026.10.19
 charset-normalizer==3.4.0
-docutils==0.21.2
+docutils==0.23.1
 idna==3.10
 imagesize==1.4.1
 Jinja2==3.1.4
-- 
2.43.0

