Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7AE606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SuuCuUg1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqHvUO/c
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F15660B36;
	Thu, 17 Dec 2026 07:49:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qtSP7mGSLShL; Thu, 17 Dec 2026 07:49:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8D96D60B49
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797493785;
	b=eYLdPhJakxbcO9BwUHUA5gegyP8CK/lj4DMJW9sST8Jz1dv+mSofuw60fNjRw4rJ2NoQ
	 AittjmitAYJDIb9Rl4HMNkOY2u4sBG4HrzTGf0aDzL/jdLbEB/pW7hY3g8wsUvEyb9Jok
	 tbq2A+GpsVG4XRQVYv+erxu13IndPGQuTa4gDFfX+MjwO3G0LFFPBJDnyUc2AawfPaXUk
	 i4SI8N1Ces3hhypxTksyM+g+EWfkVIfyVHM1oaJe5ht6iMBvskdbF/v3KYqWTvRFz20xB
	 rX1fgkEGbS2JolxoitNXsQWSbmFkTp7OOMYh6otUw8KJoaxOR8A7V+Mf9yTUanXhNNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493785;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tDDmF3QI9Fty5AHgamEXtUvp0qBqTc/iBHEPMtSjKrY=;
	b=qqa9Og43ua2V0wuXF0Mn3O9ZeOogtogV1zzaT3B+icjGoGWV7K3JHP3CDiZyDnzsCz9C
	 0K0FmOvUQL0nmNjyWwy7oUT2udg3+X22V6cRyHSOWtX3icaLk0oafWESYY/Q0O0J2QFw1
	 E4PEPZUri95bVC8Q9FLyHYKPvUYv6sfbMcK/7+pWc2l48AGmYY0rHzfob59Wt4bjcI4CB
	 TC5yG0MNFB4kukouI44PnApwJ2Rh6jAiC9AW/02RdLO7JSEHnPQLkqmpBl/V4GXfaIUDX
	 u4YtSlLYfmcKwygwaCsqpXQtPHv7j7AwLyliVR+YXmBwF28kJcm1Gpt+NcJbVZwY/1g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797493785;
	bh=tDDmF3QI9Fty5AHgamEXtUvp0qBqTc/iBHEPMtSjKrY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SuuCuUg1u4oBRH/HaJn4z6HTVYFpHioKZmPLG1W2opclpR6uMviS1j0SEfWEWF9aZ
	 LrF5SZL0t4IG0I2zLk3v5sbDXPRORb3/5G2foDpEJMXZs24ZGbM+xF81kD2q7Uy9tv
	 k/9BjsKXth995gH+TcstDbJn80zCN+Wm5SmchOVbzjOoDyf6l1+u7TQccBCEZDwxX7
	 +2E4NPBJdK4rlnaAFuStwk5Tlf6YluIKHscR6Urz1a7O7AkF8bVW1pQgwbNMdN7vB0
	 N1dPjD59blT4D88wks5OcYM39Ql158+LXQY/5+Ad1fJ3loySu1cShuJwAT+91RupWF
	 EkdHYI9HWy0eQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D96D60B49;
	Thu, 17 Dec 2026 07:49:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D680675E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:49:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C825540D7F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:49:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sTYfofdPVTcp for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:49:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 13C5940D74
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=LqHvUO/c
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 13C5940D74
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:49:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 73D416156C;
 Thu, 17 Dec 2026 07:49:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E98561F00936;
 Thu, 17 Dec 2026 07:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797493781;
 bh=tDDmF3QI9Fty5AHgamEXtUvp0qBqTc/iBHEPMtSjKrY=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=LqHvUO/cnAsZD3evRR1NQi3Kh85KHAeW8uXgKLOV7XZ0QpBuLJM8SgeFhd6f03edX
 ccg6ORrt2S1Vkgs3Vp7Ep16K/cckrgQOJ/kxvWWI626qkaBqSE6ZmmK0soMNfunvU9
 pFUkDqvepYiNZa8tePLRug33dv4+PXDjhWghZwhalUnqT81v0MP+BeO4W6CJh/AdmM
 lkpY67sD12fLmSS0zpuL1Em1Sxf6fbsOpH8p2FQpuz7JYT9C1YJA721op0JP1zz2R9
 ZZIP6T+zRc94r1OwnzXyIor/hUuBvlwYykCK1v3ABaiQFWEXLnaY+LP3mpdTutNR9U
 2d7OojtjYkrtA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] iommu: qcom-hyp-smmu: program the SMR mask from the
 iommus property
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, 
 Casey Connolly <casey.connolly@linaro.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Tom Rini <trini@konsulko.com>
In-Reply-To: <20261206-iommu-qcom-hyp-smmu-smr-mask-v1-1-c1f74ea545e4@oss.qualcomm.com>
References: <20261206-iommu-qcom-hyp-smmu-smr-mask-v1-1-c1f74ea545e4@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:19:35 +0530
Message-Id: <179749377548.26825.6164036304861631900.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=945;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=RUyIcl1UpfRsW4qDxB4G5nkWkXzWe4ZM3gLBRtUdlHs=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVpwjVt624uOeCzu7MAJMr6x8b3Fhh9DnqDsuppLPbc
 3cv0NmzsKOUhUGMi0FWTJEl9eu3aduE/tWGWp3ggZnDygQyhIGLUwAmYv2S4Z/5rO5ydpk3Vnuf
 5Cye2BehfKZiKU/z6d23xN43beB6a3eTkaHt9tnEEIvSly1W193Uzk6qKl6fODde50Gx37WHm5x
 O5XMCAA==
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The driver reads only the first cell of the "iommus" specifier and always
> writes SMRs with a zero mask. A device described as <&apps_smmu 0x120 0xf>
> gets an SMR matching SID 0x120 only, instead of 0x120-0x12f.
> 
> The SMRs stay valid when U-Boot hands over to the OS, which then finds an
> entry that partly overlaps the one it wants for the device.
> 
> Read the optional second cell and write it into the SMR. Make find_smr()
> compare ranges: reuse an entry that covers the whole requested range, and
> skip the device with a message if an entry covers only part of it, since
> a second SMR would conflict. The mask is limited to 15 bits because bit
> 31 of the SMR is VALID.
> 
> Fixes: d3db45cb9c0d ("iommu: add qcom-hyp-smmu")
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
