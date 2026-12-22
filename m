Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE09606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kx+dhfg6;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Uu98hqBU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C1D25406AC;
	Tue, 22 Dec 2026 19:59:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yeb-Si0jsxRm; Tue, 22 Dec 2026 19:59:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C3E0C40705
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969554;
	b=c0nPubrJUgZvq8kNHQY3gopHE6MKUewJvhmhVZ8k5Tj013y3DclaxRFsBRoukmpIdB30
	 gRXTa+iNmWbjwKQM/YqFcRcaOKlrulFRiD8NTA1poFaU02eWFViZDP57TFwEGqGzCDlzU
	 pbrmPp/zyCPGpaN/eIiGRBZNxoCcpcQyMQqxmbaVvov1jA52pS/MD+hkwyEREinvY8XHN
	 rhcRVGrhdOxBvIbeYh52/FxikICgST9QJWGHQEnvW3UF5mmCzDgcuaXs/XlIyE/8LgBmH
	 d8PinK9bvNvnq/sbiqSz6UxgSHcC5IHEC63ya8JIMj2Jm/WL8nPc353bOw+Fzm2tx0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969554;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TnXUxiD7V0dyS3bNm3wMnw1FCXe9aLiud0uWxqeRKBs=;
	b=GGGKR2rmP/yig1gB6axA9m0ClTAm6MLG38J/uGJNX43jTvRzE4DgHxnhIO+uCN8CKG2O
	 TvvE/X17Vjt0Zz2rVeQ/i817EgC6h7gwF8m6X42LN16weaCPINKBc7y0lFB77uMGU8PAg
	 41dnLzdRJQhhgqBfSnE7/+wQ1itQ84h7G81fxsIXwWY/8BXCnfO5w2ddanLlqClrMfPew
	 OfFU3TlsTYxOB3FOafGqricEx5MA8DYMT8AMSCIHvzX3BYUqhqkpP1ApaDmWZyXG4evEt
	 sq9mwO6i4eOTnwcyIHX03UgrDrO+pzOlzA/+WW5Vi7wrpnfKvwIkeGTmNA+dTpvpfoQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969554;
	bh=TnXUxiD7V0dyS3bNm3wMnw1FCXe9aLiud0uWxqeRKBs=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kx+dhfg6Njyxy0/sQ40splfYzLnGTcRwsJoyLcuKKIawIHwzQX30M4+koMsbajMax
	 D939ffHwJmszkjovtqlaCuAYqYYrMho7humiaktjdOHEZJBXvymRQ2AQEX55cLNBGb
	 JwBM+Ua4UB0O/zFtrDXgaB0rN9+kO8ywlw1r846E/3CVh4z5QjNvMuRvsrmBawbmav
	 Gasnn3cRIgmMsylIlO4XRg4YchMJoX8hToiVaTVraQOB+xT8yQy+XZtzKv2FWpH7nj
	 NsX81JDtjoO/lb+qFjJBMQ0wcyMWj0alWDfeOD+FOy5a7kGox0Np9r1S1xgC2uXoi4
	 AHQnEF3tdSz+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C3E0C40705;
	Tue, 22 Dec 2026 19:59:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C7B675
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0A15A40098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kBAuXSSZkE5A for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:59:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 52333400B8
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=80.241.56.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=80.241.56.161;
 helo=mout-p-103.mailbox.org; envelope-from=marek.vasut@mailbox.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=Uu98hqBU
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 52333400B8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:09 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jv5YQ2gJ2zKnQn;
 Tue, 22 Dec 2026 20:59:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969546;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=TnXUxiD7V0dyS3bNm3wMnw1FCXe9aLiud0uWxqeRKBs=;
 b=Uu98hqBUz3xC5hQw+e+3jwblAh3eNECCUVfflHNm9tEM5o+D416tEw80Ktlfna9aD1CjcD
 y7icpMoWfB9nedR/2B8tdUEX1aAGPu+v7ca3Bky5vDoh01KQOLxBADfTyahxDd970ndPVG
 Q+F+ykOcsFodUNDUM2bWj2w1s8a3KMrZYS+XFA56IRTbLyjgHcO42FD9MvbcBLPcJFuUOh
 dHtoJ3+ysasSqfZ1Y1gS/WSeeqqhAbK6nuwI0ZzYLwG6uyqSu2TMMB+wWfSL6y6cbOQZ/D
 DTyVwob8tNbG5TagVIXxDf4zrfdj5m8LNawcx8t8nWF3CiGELPhAvnr922QeoQ==
Message-ID: <f7cfa792-2ce1-49cd-8a2c-0df9d80a9f26@mailbox.org>
Date: Tue, 22 Dec 2026 16:49:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Marek Vasut <marek.vasut@mailbox.org>
Subject: Re: [PATCH v4 2/8] env: flash: Define env_ptr in every build
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-2-65d35a7f7e67@baylibre.com>
Content-Language: en-US
In-Reply-To: <20261218-clegoffic-env-flash-erase-v4-2-65d35a7f7e67@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: d27e86ddfeb34525cf2
X-MBO-RS-META: 5kejza7tteku76d54y4oate47s3qrnek
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 10:47 AM, Clément Le Goffic wrote:
> env_ptr is defined under an #if that lists its users.
> The redundant save stops using it once it moves to a shared helper, which
> would change that condition again.

Can this be wrapped into some later commit instead ?
