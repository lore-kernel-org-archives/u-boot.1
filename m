Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92328606A33D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=prTzIUFF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MO6vgpzT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6C00E60B9D;
	Thu, 17 Dec 2026 08:53:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iXxrEBxxZTuI; Thu, 17 Dec 2026 08:53:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C80E960B5D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497588;
	b=k7Z/u2xw66E7SGoPJcI0GzM+ponm595OGrRmrdJJXSEh/D07oo7EGI7VHD+2O2I7cqGq
	 1bXB0FlUJxkWE31ANSVGFccAKV2/dXlKeCpxzOm0L3JNbRKPuiGeyFtwXdahcqveQzK6O
	 Tg6ywG3l+1ryIaVehg6ttmay+RQdIlHPpfZLiGmESrrlWjcrGGHbavUn9+LByVi9hxQFM
	 mxQ2eEu62sggAJyQ3YV9wfjqJOtgsvGBC2mUvEctoJBM5PGqWr3/P0B6BFPZQ8FAARnTk
	 BZj+xmCpEZpsnLwIbT3MwTmEOv2XFmd4SE7c6p4ZH0wJ6roWhOOGfzdr8xrdy4TkwuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497588;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Os6awk4kZm2DcB3RKQ8pJyLI9SChfMV6YLrXabqJcIY=;
	b=NfmM6rqHj4jP1YHlnJjbwCoyUvtqZa0sBLV33mDXFRv/aVRVv1SM0Rx1j8e4sEjHgCv3
	 gNdoTX7lECFFGhmfATDs3TVhk7t18BWu6slix3V5zaxrDsT8A2CiaqeKGy9bUfDk/B6Pw
	 dTt9PMBTZeRcTn9zzc5rtL6lWbq6QDd7IOFjo03HjbD4cejXSL8pkdehhpLL2JqS0zKy1
	 Tpmc7EkoIvIP0U68YXNGRdC7yiayUtOa4PkzLphr2YucxGJuOP7jzDjy3DEECkN+WGe+y
	 GK6G9VZR1/skFX0QQJ3II4MgY0qD2lDiAioBfGNH4qK5zJkV89s03XZrs4N+QZOmNhQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497588;
	bh=Os6awk4kZm2DcB3RKQ8pJyLI9SChfMV6YLrXabqJcIY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=prTzIUFFIZALJsdCduxYPZrgBlLtpvxDOevoDkxAaW5GNmKpZvYoBkahSV8gY4kF6
	 CVQi9hqdUCAY1pKQTn6UJiHKqBw0+0SVtEsaUgaexe600mq3rDpP44285pwPyHlD0O
	 pZLi9VmrzXghWropD41zsDL18bBxF476Ht7tZABnhQa0qqUg94CsssnT6eXN+xMk8x
	 j/f2m+FXnl1EmPhBDphB4Ov12C8QCFXJDHbAUvz6qUV7L5m0nEV1+/s6uKauNNH5g8
	 0WjFRye6rjzuxlCuNgpTpfGQpBS87/H+HKUE8gcyjc7uqF86ozzqkpjbeUS/1+bGOj
	 GaTkReIkJooTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C80E960B5D;
	Thu, 17 Dec 2026 08:53:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A75D0105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:53:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8D5AB81F03
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:53:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eBiGQt4cqGl9 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:53:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ED15381EFB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=MO6vgpzT
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ED15381EFB
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:53:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7048544151;
 Thu, 17 Dec 2026 08:53:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 532231F01564;
 Thu, 17 Dec 2026 08:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497586;
 bh=Os6awk4kZm2DcB3RKQ8pJyLI9SChfMV6YLrXabqJcIY=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=MO6vgpzTOYM1zMuteIK9MS1bdSIIeWbYksurMfY6oqcz13zsUufuoainxaYDRoAbb
 uAD3QhdbVxYYOZw3RinNO3RECxrzHB8IWVmE4gN3PxGUTO58WAaVE5Zkv3vPoSKlFE
 wJ+9JNILRsUe+M9/WIUdfjb9Pphag5cacQRa8LP0ttpnseWLpAz0GYL4UHOWzRyBNw
 XfMJC7mjYPG/szJLm1S/x50nsnT4u7EDT+A6H0B4Ue6UFtRzA8oq2ZzctfAJBlGwYF
 66baYqMSp2KUYlwqFVlIDU4zVcOXPPEXI8kKo5PjvU3Y4MJsUVDbs8BrL5L7OQPRGQ
 hgJulxaAk2aJg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 6/9] gpio: qcom_spmi: add pm7250b/pm8350c compatible
 strings
From: Sumit Garg <sumit.garg@kernel.org>
To: Sumit Singh Dhami <sumit.dhami@oss.qualcomm.com>
Cc: trini@konsulko.com, ilias.apalodimas@linaro.org, 
 casey.connolly@linaro.org, neil.armstrong@linaro.org, sumit.garg@kernel.org, 
 lukma@nabladev.com, sjg@chromium.org, Michael.Srba@seznam.cz, 
 senthilkumar.l@oss.qualcomm.com, manivannan.sadhasivam@oss.qualcomm.com, 
 nathbappai@gmail.com, balaji.selvanathan@oss.qualcomm.com, 
 petr.hodina@protonmail.com, marek.vasut+renesas@mailbox.org, 
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
In-Reply-To: <20261104163408.1250410-7-sumit.dhami@oss.qualcomm.com>
References: <20261104163408.1250410-1-sumit.dhami@oss.qualcomm.com>
 <20261104163408.1250410-7-sumit.dhami@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:22:55 +0530
Message-Id: <179749757584.26825.10027689119685864247.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=414;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=0Qds7Z5i8CzurIPyA+v7YAUg3BGVCxoAbiniB4lmIsg=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVF70RjxdNNzjinF244jTHxl6Lywta5ucZ9quqykzz8
 NMJDpDtKGVhEONikBVTZEn9+m3aNqF/taFWJ3hg5rAygQxh4OIUgIm0dTEyXC9dfmej1fw3SpeN
 QxlVP1YsWi3zO9dgluPEOaVzRJvdEhl+Mctuemzx3vsU1xn3zDumXxx6xNzSO5k2bQp9osbIy6H
 GBAA=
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
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add the missing compatible strings for the PM7250B and PM8350C SPMI
> PMIC GPIO controllers, needed to bind against DTS nodes that use
> these PMICs' GPIOs.
> 
> Signed-off-by: Senthilkumar <senthilkumar.l@oss.qualcomm.com>
> Signed-off-by: Sumit Singh Dhami <sumit.dhami@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
