Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3AC606A338
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=npaUc6wQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWPH20yM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6E1FE60ECF;
	Thu, 17 Dec 2026 08:42:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7REX2KWjooTg; Thu, 17 Dec 2026 08:41:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 69E9960B9D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797496918;
	b=kFCbL9s3G8Zd98JYzdPIhHXFLO0FnpqmWcRWje4qZQ73KTWoN8fuKoqLvz1u+iZQEa2q
	 DHv+0Sks9WxXShmMGubWLJi82WnHv2n3LAG0MrU77ZBp10T7h5KyL7at2m/xEWGJ+DR1o
	 IEWxO18OliRtW1HRbPn9AmTQp4ZpBDIuyxBg7mhD7BG3BQB1yEJ+AnuwsP0gQZFcWyrCd
	 d99BkIX92G2uTNGISVBRzGBM/Fh9U4SNzztGXynJqr7kqm3O/+Xrwe+ll04vpguasppPH
	 TXreHdJDr90L8FIEMKcqWdu18OPL0+NyVj121orIbAYO74sw6PiEJYNf/9gCCQh9FUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496918;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Odkui1jpuUWdkHFexewpde8kVKPBzjwpopcX1/X9U04=;
	b=BQEbOSN/iQzbQnR93IUk1iyFsJXnzwsjMGxfRQV6Ndq25VxBNV+ccbcJzRZGHnqU3ikm
	 YypNaCnlw2WvRVGypV1c4t90h1dhK5C88GnGS3j5REzJEH8WzNSTMoBj2vEZZ1NNSEydu
	 I6RaZR32smqYJ5Yg+iHHCaPYcm9ff4dCe8SNFkzuL1qrT15Moaxtc1+Xf9wv8twJNO7uK
	 wOX6EUownzKXcc4mZ3jBZn/zV7H79QiLQ/oOPimb8baiqp6IQ8yxTWQTPhQE8VrF5EegT
	 pboNDdROIeX89TT+w7Q89eASo8+r+zdb3xi1DkeByfR4xiQ1LrTHrF8lioVK7gP5hgA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797496918;
	bh=Odkui1jpuUWdkHFexewpde8kVKPBzjwpopcX1/X9U04=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=npaUc6wQOzH27tu70+gSX2Qko43aAt/f+oPEvGxjv3O0G0qYUcy9uJMQOAaU9yWQk
	 XDGSiPTqGpPjTlWltG0k/lK52KDNWkVmufUtlGP4oTbA05BAP1HGHdHHqDJ8DGgL33
	 PivjSSNdnqQ+TinZdvAfOqEXxp6d9j/kfSRVBFX0WoLiydeo06Fg69CVAAcK4o95S/
	 OrrcJdXjDzRvr127QXvk4jnT2kIw5cdKqy6w9ClZ+d82VQtMFNWdBoj4BEaec+TKbY
	 /nlZydbJyHu8nSOh2/5+/4VvHM1f7zRpIRHXjn2qJ1RU3ywrhI6ehOjQymZ0V1aAxv
	 Jq8V08Z9v9fwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69E9960B9D;
	Thu, 17 Dec 2026 08:41:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 233571A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:41:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 088CE40231
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:41:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z-Cw1scWkQ4Z for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:41:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 13293400BA
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=GWPH20yM
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 13293400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:41:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8D88660F45;
 Thu, 17 Dec 2026 08:41:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B49301F00936;
 Thu, 17 Dec 2026 08:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496912;
 bh=Odkui1jpuUWdkHFexewpde8kVKPBzjwpopcX1/X9U04=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=GWPH20yMrShNrE0BgtmzXHlxwRTtrUPvASGHc+agdr0UWDPlsscBP/3SpKFBgRJ8y
 cG5zB+TLSs3ExD1TVjn4u1Wj7lu3u4nVB9iXEbR685PQg0e+MToLTHF9yv2ggjtNUV
 D/FULJswu7yIaWNtmAW9S5SF0V1aohYK55Cf1BBn63jzLCpGOlNqalVQha/BAG5At1
 SfAqfFkwc8i4CLWIzWdE1+FWDWyyTF7XXNFW13sL7GG8vfrsDJ7LFTjtul+xwCO4cD
 SUdQKRRt5JB0R5m7S9QxyhkOL40ccTPdjajgIiIazBpi71GUkiBws9RE3KFTCICTyU
 hUKKb+nrQGhTg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 3/7] i2c: geni: Fix 19.2MHz timing values
From: Sumit Garg <sumit.garg@kernel.org>
To: Gurumoorthy Santhakumar <gurumoorthy.santhakumar@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io, 
 trini@konsulko.com, ilias.apalodimas@linaro.org, peng.fan@nxp.com, 
 jh80.chung@samsung.com, sjg@chromium.org, Michael.Srba@seznam.cz, 
 Varadarajan.Narayanan@oss.qualcomm.com, balaji.selvanathan@oss.qualcomm.com, 
 aswin.murugan@oss.qualcomm.com
In-Reply-To: <20261021125003.2948090-4-gurumoorthy.santhakumar@oss.qualcomm.com>
References: <20261021125003.2948090-1-gurumoorthy.santhakumar@oss.qualcomm.com>
 <20261021125003.2948090-4-gurumoorthy.santhakumar@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:11:44 +0530
Message-Id: <179749690411.26825.8507748935634208848.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=973;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=FkDMZjdy0w7jImawG+Hzz0hKOAl7jJTuwoeb5t+8R3U=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVF3jHJF4tTkvw6VjcdELn2mWHiydKXb7/38B5/tm2+
 mNBT9PVOkpZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAib+0ZGeb8OtFUYPhb+5CW
 tZbje76mQs27f0QWpfdyT7OZJ/W+7jYjw05OY96kA42+zJsTFiWfXOPCwLUyL1vzqtAOny0uXfN
 XsgEA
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Align the 19.2MHz GENI I2C timing matrix with the Linux upstream driver.
> 
> Link: https://lore.kernel.org/all/20250505221419.2672473-56-sashal@kernel.org/
> 
> Signed-off-by: Gurumoorthy Santhakumar <gurumoorthy.santhakumar@oss.qualcomm.com>
>
> diff --git a/drivers/i2c/geni_i2c.c b/drivers/i2c/geni_i2c.c
> index 7498cbcb41a..c6d0d4f206d 100644
> --- a/drivers/i2c/geni_i2c.c
> +++ b/drivers/i2c/geni_i2c.c
> @@ -97,9 +97,9 @@ struct geni_i2c_priv {
>   * source_clock = 19.2 MHz
>   */
>  static const struct geni_i2c_clk_fld geni_i2c_clk_map[] = {
> -	{I2C_SPEED_STANDARD_RATE, 7, 10, 11, 26},
> -	{I2C_SPEED_FAST_RATE, 2,  5, 12, 24},
> -	{I2C_SPEED_FAST_PLUS_RATE, 1, 3,  9, 18},
> +	{I2C_SPEED_STANDARD_RATE, 7, 10, 12, 26},

Please refer to the Linux commit rather than a stable backport mail:
a815975cbaeb ("i2c: qcom-geni: Update i2c frequency table to match hardware guidance")

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
