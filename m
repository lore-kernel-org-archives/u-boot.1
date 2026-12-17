Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBB7606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XTmAAU1p;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VBV9YGKO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2E5E582231;
	Thu, 17 Dec 2026 13:31:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vxE9jdl6FXF4; Thu, 17 Dec 2026 13:31:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 59EAF82212
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514290;
	b=jS55ArQauLd2Ince/x5EgIv1Gt+DldH63nkU/N3vieWNWkD9+qAEVPZQmjxpWUhaKeqk
	 Abs/kAl64FOjys7/KAb6M9/Bp319OqrC9nh82es/kgd1tQ1wcoa3mU3ZQQ0/Arkj7OajN
	 nYWY9s7fNeiWqMD1YM9WwR34xXTke9W4gchq7BCkWm5h9SFTXm21AYsdQJgnnvzRr5kuP
	 rm09Ie3dOyGtOf08HeM3AxrdIqkiUTVb31CZsEv0fFzKnTaVYSYIahjbDqyW6UHk8ioId
	 ptFLgsOlv05XgjbyjdtAcRcKNeILxRLDsz4FtZEhJ5zlbWcRVo1iE/Eybt8AO+MlWXg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514290;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0OCzyxtYMyr9gZj0R8MboOJl26Qr+KCJQHCGFjbzJdg=;
	b=YU3Lg/iZS1H3xDwmGjndGvD/IJ39GNVc3GiTefPwmB2JMTHSj9slT1byCAG2K8CPcnl7
	 TCAJnhSKAtn+WqTW8mwMbcmd1kXNIg22HuS7n9GNyiDk2Mc9Rz/9Gx86o495qbTyLfmSA
	 GAKusliG1bUGl2q6z7qmBrR9TpkSUlGlnRXvhuy0KACNyIQoaCt2xUo1O8P8cqt+sO8vO
	 pAhnhlm19T4ox3lBlQAFMDQJ6AjkffKmztGwQYlzO5xvCG3OLZmWUDqNH07brDtRXnRCt
	 BU7KHlwNvP4v2+MwgolUMGVXI/Yimzcsl6woFzBzmnh6tXO9g986BlcRd4rQhbzBLfA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514290;
	bh=0OCzyxtYMyr9gZj0R8MboOJl26Qr+KCJQHCGFjbzJdg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XTmAAU1pPbInoswjtBSM8wVrPahmuG6hUe1XzyVgeCBV6m4eWsnx9lm1koc9GgJ5g
	 9wUptEHbtU1RhSaAIAhFOfOGmj8j++UqJj+RhHubQMvNwH/HFA9gzrbGvU1T7RbbLe
	 qX9scJDuN/IK2QIUVOciP5A258H5fVOo9qC/4G5tD7NVyIzUd8ot6iBhoCTq/jIGg/
	 j/wLDnk2rWSM7Oms22XGDW5s/pLsamTUb/8w+zGAcQxh9OwMkI0AxVj09yFmZZEkkA
	 RmFDj4SgbEX/70ZzlnnbXj57qYbOdgLZ2E5RG4fY/NNFbCm3p9xgFcZJRQ+kirQmXi
	 4TTZ8TdqUBtNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 59EAF82212;
	Thu, 17 Dec 2026 13:31:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DF17D105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C55D160EFA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VRal9vkrrRvc for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EB6AC60ED7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::630"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::630; helo=mail-ej1-x630.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=VBV9YGKO
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [IPv6:2a00:1450:4864:20::630])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EB6AC60ED7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:20 +0000 (UTC)
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c52759d62feso14676166b.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503839; x=1798108639;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0OCzyxtYMyr9gZj0R8MboOJl26Qr+KCJQHCGFjbzJdg=;
 b=VBV9YGKOpmVZGJIgRk1zGqvUTnVwChqQk1Ize37Ujhxh0oWDjcIP8Y3qmlnD4XTDOs
 PZUFfPRwtJ0nmk3KC3liARNxb3xuzxVeT8z6rgaaufXj8Ha3Vk4Zn2d2mGupQ++wV8v5
 qBvwxQchscgpPU3SEwKNIQjRwzbtws4/e2QdkuymylNExQxFt80wayagE/DrFyz2qFJP
 PrFOEzSkyR6hYh1PTYbPDJJg3sl0KQIyq6UxqY781kDZVP1f2aI88NzmH8df6Ta/ilen
 DXTVC/Zba3gT8P4xuW4FsggTK/xmRRLCCnaTl6IODUsPfuC6gzRT1yU16UetRmExIwzC
 xvkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503839; x=1798108639;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0OCzyxtYMyr9gZj0R8MboOJl26Qr+KCJQHCGFjbzJdg=;
 b=GQoyk1eT2XywlUvklBMXqKVm4GJ5ilsdDtAp+mhBLmpBTi1qgvLSr0ZBoUadbEejqj
 MUDfTzto20+OS7eyssQ2CcY3KHgo8ayKXlnS8swkJtauqhnGzPlZkivd8BkKHKrYIWJG
 EwM9iutP4meUn9+tmjtAzf/icMsmJofrTpJLZNiC5u1/aW1mKd62XKYyX61GeBDkbViG
 5DGx2ba7WJzApUgRFig7lu4Wi3JqRV12KMU9rFW44OHJrEmpXF0gPkMVOnzf3ZZKOSmF
 0FuiqewS9KJKQN/ezIjyCe8Kdp7g52KgcSaPuot+kknScmM5rD4pD2L94A0SaTPLrW/9
 Qt/A==
X-Gm-Message-State: AB4q+uEj9kd6QjTJRkqPhpFx6R/turrsSZugWCNLrxynTvbxZmOjzNXz
 jD8c2fdFmHQqCKNEnBYIbhBqGFzVzKdKBE12bJBJVBkCJYMmjCeT9AaQwvuua46KcXTFybaGL4V
 x2mEP
X-Gm-Gg: AZFdTZe8HLgY47FnRqQ8ohyk9n98IoTZ/yIprqLyA4j8ViqaaF7tJPq09pSVJEFR1/k
 aPNLSNB5nriIfXbd34LkANiWoHmC5g6Nj5dSbzoBQeO0jX4JWvIVRIGWED6g00Ivnrc3ujCH4tB
 GdFccY/GOxUKDQnyU66qC00/CIcgJ4/+Zp7KFovzgV1mMUv0YM9Z31oO8mGIl7PKWSwgXR6A8Rm
 0hq234s20L61wLAWy9+D08IGtm+trSAPOXpGnlyhU7VA+xnkwOwP/PxsYPIWdJeQ5iLmn+tkXSe
 lsARVwObkidd7gV0DfsayiWli7D9iJbdnGEs6Fy6Uvt+qeqV4YphtgnpvrgnMqEoFr3Rol7XqXk
 566IDcCaj9AQrDsKUs4noaIv9+n7xs01MDohRDY3+A+a5IePuiRuFOKhvp6vHcPuzFkJB5u8OxZ
 2vzp9ZsTAcWBJQjND7O9a+z5F9uFyObPi3tK62kPatHVP1sVyUwoA/OlfTXIjRJAYmpKs27t6ur
 9nrOGtkzjXhsUKtyDFOomwC9K8WGJULVF3/JpGDYTt2wIWxlqVRPxt3IbBTrwTb9BQK7K9R+5vH
 Ml6Uqx6+Zl0gM7fgrz4DJe8JRKIXBB+yReQWA3hyO3b2FeWHLA4iceO+VnUKsM1DA7j1RL2XJ8D
 3aErj+T8wUQ==
X-Received: by 2002:a17:906:514a:20b0:c51:3b84:6fb8 with SMTP id
 a640c23a62f3a-c56a36fade3mr98989466b.4.1797503838554; 
 Thu, 17 Dec 2026 02:37:18 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c9986661cbsm1586277a12.5.2026.12.17.02.37.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:17 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 09/16] pkcs7: fix the value of
 MBEDTLS_OID_MICROSOFT_SPOPUSINFO
Date: Thu, 17 Dec 2026 11:36:46 +0100
Message-ID: <20261217103653.2814395-10-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217103653.2814395-1-anders.roxell@linaro.org>
References: <20261217103653.2814395-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:31:11 +0000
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

MBEDTLS_OID_MICROSOFT_SPOPUSINFO ends in .11. That is StatementType,
the same as MBEDTLS_OID_MICROSOFT_STATETYPE, but the comment above it
says 1.3.6.1.4.1.311.2.1.12, which is SpOpusInfo. So a caller that
looks for SpOpusInfo with this macro finds StatementType.

Change the last arc to 12 (0x0c).

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 lib/mbedtls/external/mbedtls/include/mbedtls/oid.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h b/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
index a5c0e0ff2a28..cb5d5d7e6837 100644
--- a/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
+++ b/lib/mbedtls/external/mbedtls/include/mbedtls/oid.h
@@ -262,7 +262,7 @@
  * {iso(1) identified-organization(3) dod(6) internet(1) private(4) enterprise(1) microsoft(311) 2(2) 1(1) 12(12)}
  */
 #define MBEDTLS_OID_MICROSOFT_SPOPUSINFO  MBEDTLS_OID_PRIVATE_ENTERPRISE MBEDTLS_OID_MICROSOFT \
-    "\x02\x01\x0b"
+    "\x02\x01\x0c"
 /*
  * OID_msPeImageDataObjId: (1.3.6.1.4.1.311.2.1.15)
  * {iso(1) identified-organization(3) dod(6) internet(1) private(4) enterprise(1) microsoft(311) 2(2) 1(1) 15(15)}
-- 
2.53.0

