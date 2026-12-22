Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D82606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PZlEzMmo;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=N0iwD76X
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69EEF60AD8;
	Tue, 22 Dec 2026 19:59:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XJ1K24Yfj3Lj; Tue, 22 Dec 2026 19:59:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7CCB9608D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797969563;
	b=UVUZQ7l54LXaUHMLpJGys8kFl3UYvk4qWU2wWeK4Z/GyhWB1mDPnd+pRpfkh62Svdpg2
	 yYyDjenG6e1bPweISn9xIhzrjtIH9NL8wjy8xnQf/DHPI3eKcVvDaL3Gu0FOLI6McE4Qw
	 3g7HnRRnCXc2h9kcmJWPP4SU2RBjNYqISHeST+crIWWqac84b2fqvgUp1NNpLeCqNYaP/
	 afXTPXFMe5XL/R8bruvewfEpcZTxnso4RSLuiddFLNNiW1bQk/Wx971SOpAAF9TNi6kgu
	 Ogq3yfpEGom4GPZI/C0jm5UDJJFWIbpCPe44R1Pg/GQY93Nj7ZbnGqEWv1b3MJp51aw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797969563;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qtp6OCf7MnHRK1q3xLgO+KKg27cf1CI/0RDmyD7+yQA=;
	b=EynjhpuVVXT9XApfstcvbwM60A4f2sLsU+IsYeBXg8LjL+Y9mES2pZcwMKXuZIKhfEpf
	 dsJhdJO1+WLTjVAz5A0USWvbq835tVNDJQ5R4NwNY7g91JvqFmiTcXAGsumAr1Jvw3OVS
	 8fCGj28Fak+TOIYkq6m20wUpHBIJ91XUkN9yClqe3qrVkzhHDZtHYwk/6nOL7qynIE4cO
	 ggVxAStulcgfDrMJW5sIrFlvw0y/c7H9MygWWE5LVBKJbkvv87zcMhm5lxOdvTWq5Un8x
	 NmEhW8GxPl2iLC8IuaxQm76BpISe1qXFrJetpSuIMNGERU//QcA17oXgMXppl6HlzZA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797969563;
	bh=qtp6OCf7MnHRK1q3xLgO+KKg27cf1CI/0RDmyD7+yQA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PZlEzMmoT6pn0gjhjLvL0o6iSLSJwt+B4PfG5LcsG4E8M7dpJUK2sPxRpsmmJXNbj
	 3jfaWtC7phhgc8bysvcED35gk2/VfRpf0V0Ag57A+KCvUVeuuK6HH0iTs5eOaNidq0
	 qa+66UwxDQF2cXBVSJd0S9MMll6CjW8k1nRWfHIcyprbolUhHQQKDpOJPwDcxTsdZt
	 VLTTbhPfqAp5nFL93LV5SoNJSu+RjchMj4vWuYwc4dp3j86rX49VzCTiQNDYdbAmZ7
	 qYlJNHL249bvZBNkDt4Bb/yS1ZjpxAg16yd24zN1pyJEddKXhSgwMpjnpdnQof7OrG
	 NmDwqSF7O1HmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7CCB9608D9;
	Tue, 22 Dec 2026 19:59:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A663D352
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8CA58400FF
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GxGRu38zeD-j for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:59:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5936240098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::202"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::202; helo=mout-p-202.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org
 header.a=rsa-sha256 header.s=mail20150812 header.b=N0iwD76X
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org
 [IPv6:2001:67c:2050:0:465::202])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5936240098
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:59:11 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jv5YR59cfzMm8M;
 Tue, 22 Dec 2026 20:59:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797969547;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=qtp6OCf7MnHRK1q3xLgO+KKg27cf1CI/0RDmyD7+yQA=;
 b=N0iwD76X4h5h2Qi8PdVyFcBxcYq90PHQr41HHfW2dFWyVyIgPUUmTQL+kVNESXVmSx1t2W
 4CXK18/jrgoeojenbifUMP96jWu/klru5PJIVEXcAfLv3E68VZrjSHu0TuEzzR1wWQH02v
 6SDK53tllII6Xab+C1JA7mr1ZZjA0kB/NTibkOJ+W9Ae8eI7rUUGPUcfkdv+Cfmx+aRfSd
 L2pU3SdnZxDk4poD5FK3lr1NYhS0urWhWb6CmAl8ubQU7kL7PmhklKoHNWaMR3GIi+imZw
 gh8AzsAq7reRJ7K12vY/umMFTfqDKLRBBERqEOoIV4m2SJl4fh76hFnB5O/H2g==
Message-ID: <540a327f-e7ae-4d48-8605-d7200c163107@mailbox.org>
Date: Tue, 22 Dec 2026 20:54:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/8] env: flash: Factor out the sector erase and write
To: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, James Hilliard
 <james.hilliard1@gmail.com>, Jerome Forissier <jerome.forissier@arm.com>,
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>,
 Weijie Gao <weijie.gao@mediatek.com>, Fiona Klute <fiona.klute@gmx.de>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
 <20261218-clegoffic-env-flash-erase-v4-4-65d35a7f7e67@baylibre.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261218-clegoffic-env-flash-erase-v4-4-65d35a7f7e67@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 836ebd462607dac053f
X-MBO-RS-META: kmzq37e85jjqnkp6opqopx3a795ky9pz
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 10:47 AM, Clément Le Goffic wrote:
> Adding an erase operation to the flash environment driver would
> duplicate the sector erase and write code of both env_flash_save()
> variants.
> 
> Factor it out into env_flash_rewrite_sect().
> This also fixes both variants, which returned success when the sector
> erase failed.
> 
> Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>

This really has to be split up into smaller chunks, else it is unreviewable.

[...]

> +static int env_flash_erase_write(ulong addr, ulong end, env_t *env_new,
> +				 uchar *obsolete_flag, char *tail_data)

[...]

> +		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
> +		      addr + CONFIG_ENV_SIZE, tail);

[...]

> -		debug("Restoring the rest of data to 0x%lX len 0x%lX\n",
> -			(long)flash_addr_new + CONFIG_ENV_SIZE, up_data);

[...]

> -		debug("Restoring the rest of data to 0x%lx len 0x%lx\n",
> -			(ulong)flash_addr + CONFIG_ENV_SIZE, up_data);

[...]

There are various subtle differences which are real hard to spot unless 
the code is incrementally changed.

This is what I have in mind, compile-tested only:

https://lore.kernel.org/u-boot/20261222195238.99502-1-marek.vasut+renesas@mailbox.org/

-- 
Best regards,
Marek Vasut
