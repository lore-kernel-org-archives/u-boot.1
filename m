Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DE2606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 08:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SkxqzB/Z;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HwbmEWd/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6C8D9406B2;
	Fri, 11 Dec 2026 08:13:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ekcClSWFamNL; Fri, 11 Dec 2026 08:13:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9A1B640A95
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796976799;
	b=HEeYzzfVV4RYV6aGfgwvz5EvYUBnSuomioJY32YcU3Cl3gorr9WrBzyr9XETfCSKuZCU
	 +HaMbzWzKjPasGk/VrpRtALzBDl+n/Kf33meqo+t3JN184w6NiM4uQmpZsGVIP1uzB3gB
	 lOBseMGAFo3AUKSMutInRQO75Sc5hN5wYqNZORi3aUbDCkRK+jq0fhgiRWGWdLFhpj1gu
	 ttrPo/MvaiXEItrDwKi/ZnaPXiX83/Aa09sXhwsFnZKnTs+8byaytFGh3Cl5GFCnBcXPW
	 9cgfWca2O8eeKEU7vgNCLPo9rYbn+T5qxdKorXoOc7dOx/bqwiUovVkQuIk98tr0plw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796976799;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1qOgGbIazeZNzMqFScQo8mt//Vz0MX0k7UKgsl7vINg=;
	b=WYrf0bAFeT9nQuCa9D76Nnpk7uEwRS46TP5HAYdE1rhuA25iAwvgKPTOxd59mR1Z9L5R
	 c3oL+7Li423KBOGbghNKW98mCTrw9AxqH8nsLmNQ/LHRTjyPRM1X4brClrnJz55wepQY8
	 i2eaxuOfz/xhnyujTFUzGcw/p9dfgGbKhHUn8nOf40ezYdZbeipsOpX7GK70TXRgIaBRS
	 v82wzxkUTekZTIQ1VQH7BbPpQRBAD9Y+jHl/me73BH/lpbLLvmqsL21Ymy36t/e9tH023
	 BMQDlydWPpp4dRqCmKJItmT8DEz+64b3gPjjmD1ap8UBoWatqAhT9nY0cOiOvlQCQXQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="HwbmEWd/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796976799;
	bh=1qOgGbIazeZNzMqFScQo8mt//Vz0MX0k7UKgsl7vINg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SkxqzB/ZSa7U/FmTCUkSPwyw87q5jf4dNFuLT0v9sop0IuFGUOSuqOxyMMq28d7GA
	 2/EZhyeNfpxPN2kDW26UwOWcHQ6V1QZdihjQh1Lhb9hg0Ec7vKN2uZbUIYprGNCFc+
	 mn/TidDRfN5anSGNzLhK0NnzY290Lb4ihUHiUi9KW0YHkOHKlZyOx86aH0ijwq90ro
	 Ro9C57ZZ+hyONsqhRtJNgMUoByL75uRVmZKftZIFOT4zLhGURzuNhZ188oQKH9l5tO
	 J1aIr/MGPezE1xE2DsU7xtPqP3STl6KvRzQLnNLopzWIJNU7q1gkkc16X43/L8qpIX
	 rgQ8KMNOqBJfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A1B640A95;
	Fri, 11 Dec 2026 08:13:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2148F325
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:13:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1316340588
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:13:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7M17M13kMi1G for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 08:13:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 580854051A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=HwbmEWd/
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 580854051A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:13:15 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bc22955e6cso6613315e9.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 00:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796976794; x=1797581594;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1qOgGbIazeZNzMqFScQo8mt//Vz0MX0k7UKgsl7vINg=;
 b=HwbmEWd/35bNZjrbfmbgc1vQUkYlUkwJir80oxlvMlc3fuxuz3DO0gBCi20h2I+0cx
 gZYQRmaZR30ZrtcgkvMALHQB6dfli6yMjLL65pbSQAGxGA2l9v13XBuhK5Z7gBXuf6JV
 LmXxytxCyQMAcxMRSZBUObN60PnrK8Hj8kh1yLduobKSNW3bCxrJMvxcu3cUmpY03kII
 Pwc+Ob4XToWTcAXjzD8PSIaWM+l4rev6jRLrTsEnzAyR1FZVeRLga4XweSAuQF56RwxN
 dF1/huR9x5lT96duR1Bo7RYzUNOUnIP34QKJOVWSEexSfCaVYzfyHP+cZ2VDnuhC8qFc
 d9gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796976794; x=1797581594;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1qOgGbIazeZNzMqFScQo8mt//Vz0MX0k7UKgsl7vINg=;
 b=vnCsnlCnjKcUVQkt4eVScLp6mq+Ge3W9fQtVxm465O8aeOaQHdncKp0CRwr4oUl/Zi
 YNeT6j/CeTlL7Q5twbyEuO0eJzlS+dGo9LuXPYtgUXQFxEgphQDajE7stlQ+YqUj0t+V
 XmzaWcpnASMRreLgM73mvb+ly3T282w9d80szVjl6gL8A0HfL0SAnzQ6H4U1PFGoCxUI
 Sa5Q3e69dgP3KMOrRPrpQN88QXVzRy8wiv2gQaDa2SZxIcnmFehvXj9TpTN0WkVP/arj
 uapMRd2shcKSDGaqTciEKgMnLYWcZhY/fJqNV/683yede8s1xALBT6jnPdC+huK+D4Fh
 7KdA==
X-Forwarded-Encrypted: i=1;
 AL+hErHM/fXtqzKN6N+52E1qfe+Hi404+yDMzL8uAPKNfQPKj/IAme7HEIMWz/OC0ZEsZPrxSRyWfYc=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/kOA5TcfZqM14WH3LEnSiNzWPcxNUUjgJ+0XYEMVDQYmpXfGGI
 0Yw1I3ASToukmfyLwVL3MTG7aaM08D6mRfwQKJ4s5WMzhHJ1GrKKbJubfIcZ7mJF/Wg=
X-Gm-Gg: AZFdTZdLCpXfIYkSfgCkaFpk8exhohw29TgXjfLsApZCql+3dBWOhXR2HF8F/R6QClO
 bszV3u94PT+VQEHxo5yQdq/3v/OrfSWYqX9Q4fvyFOFsu2OnrAWjToODHAvmtoczGN/U1uzku7y
 jod43d1jSbba2KYtMDVAHd2Odl7BAZaQCr/zG34iW3drlfo12iElw4/w/wPjK03DZEkeWK8hkl/
 oBOO8tfg4k9WOmiIAb3+sj04YLsrKHfsi80AijivDHFi0tMsdQJ6Zju4Lj8Eu3zS1mdJt+EN7qy
 DShBJrrwlbQBl53wP3xDm3REwzB5OELHMzPDA/sAy7t75Yu1TTX0ZRVggEiQJMi0z3uQwCdl14T
 XgTsq5B8PXuawYY4gdiPVpaN7DbESGgg+r/+zp0jzIuU9OEHgxah0paTF3dK0XrxKXlDLt43+Tj
 hHpw+vjL6aeBEjyudakyfB9oYVzPWDu4ISILaak3UgWIzvttVDHUKB7JYk6OzvQ4l4PItgxV6gL
 YMP4CJRmaLpOt7BA1ncavOkNd47N8lxXfwvMz3L4BZK8R8KU7rXQBINFyYNplxlO5+rRWjmsWRx
 RPRsusc27Gn+0DkJ+ECrANZ8Da+V9HGG0F4WMl148AUs651exkzaa5AUNcI5OL879oEorSRnuNv
 /GIpmjew=
X-Received: by 2002:a05:600c:c094:b0:4bc:1cb3:ce9d with SMTP id
 5b1f17b1804b1-4bc27a59195mr25490595e9.35.1796976793945; 
 Fri, 11 Dec 2026 00:13:13 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda?
 ([2a01:e0a:e50:3860::642d:5bda]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ab670sm30427405e9.12.2026.12.11.00.13.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 00:13:13 -0800 (PST)
Message-ID: <eb7864af-638f-4df4-a2a0-82e930ffd697@baylibre.com>
Date: Fri, 11 Dec 2026 09:13:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] buildman: read the commit list without patman
To: Quentin Schulz <quentin.schulz@cherry.de>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>,
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>,
 Johan Jonker <jbx6244@gmail.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Peter Robinson <pbrobinson@gmail.com>
References: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
 <20261210-remove-patman-v1-2-d1be3b14b16d@baylibre.com>
 <0b346179-8a96-49a2-bdd7-0dcd7aec7dc5@cherry.de>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <0b346179-8a96-49a2-bdd7-0dcd7aec7dc5@cherry.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Quentin,

Thanks for review.

Le 10/12/2026 à 21:58, Quentin Schulz a écrit :
> Hi Guillaume,
>
> On 12/10/26 2:40 PM, Guillaume La Roque wrote:
>> buildman only needs the hash and subject of each commit, but runs
>> patman's commit parser to get them. Ask git for '%H %s' instead, so
>> that buildman no longer needs tools/patman or patch-manager.
>>
>> Pass --no-show-signature to keep gpg output out of the list when
>> log.showSignature is set.
>>
>
> question: is there a scenario in which we *want* it?
If I understand correctly what we had before, no: the idea is just to
reproduce what patman did (it skipped the header where gpg lines are).
>
> Otherwise, simply add it to the default arguments in log_cmd? 

That would also change the other log_cmd() callers (the commit counting
helpers in gitutil), so I would prefer to keep that for a separate patch.

>
>> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
>> ---
>>   tools/buildman/control.py     |  92 +++++++++++++++++-------------
>>   tools/buildman/func_test.py   | 129 
>> +++++-------------------------------------
>>   tools/buildman/pyproject.toml |   3 +-
>>   tools/buildman/test.py        | 108 
>> +++++++++++++++++++++++++++++++++--
>>   4 files changed, 173 insertions(+), 159 deletions(-)
>>
>> diff --git a/tools/buildman/control.py b/tools/buildman/control.py
>> index d8f64833c496..dc359f723d27 100644
>> --- a/tools/buildman/control.py
>> +++ b/tools/buildman/control.py
>> @@ -7,6 +7,7 @@
>>   This holds the main control logic for buildman, when not running 
>> tests.
>>   """
>>   +from dataclasses import dataclass
>>   import getpass
>>   import multiprocessing
>>   import os
>> @@ -20,7 +21,6 @@ from buildman import bsettings
>>   from buildman import cfgutil
>>   from buildman import toolchain
>>   from buildman.builder import Builder
>> -from patman import patchstream
>>   from u_boot_pylib import command
>>   from u_boot_pylib import gitutil
>>   from u_boot_pylib import terminal
>> @@ -86,13 +86,50 @@ def get_action_summary(is_summary, commit_count, 
>> selected, threads, jobs):
>>               f'{jobs} job{get_plural(jobs)} per thread)')
>>       return msg
>>   +
>> +@dataclass
>> +class Commit:
>> +    """A commit to be built
>> +
>> +    Attributes:
>> +        hash (str): Full commit hash
>> +        subject (str): Subject line of the commit
>> +        sequence (int): Position of the commit in the list, starting 
>> from 0
>> +    """
>> +    hash: str
>> +    subject: str
>> +    sequence: int
>> +
>> +
>> +def get_commits(branch, count, git_dir):
>> +    """Get the commits to build, oldest first
>> +
>> +    Args:
>> +        branch (str): Name of branch or range to list commits from
>> +        count (int): Maximum number of commits to list
>> +        git_dir (str): Git directory to use, e.g. './.git'
>> +
>> +    Returns:
>> +        list of Commit: Commits to build
>> +    """
>> +    cmd = gitutil.log_cmd(branch, git_dir=git_dir, reverse=True, 
>> count=count)
>> +    # Keep the trailing '--' last
>> +    cmd[-1:-1] = ['--no-show-signature', '--format=%H %s']
>
> suggestion: add a format argument to log_cmd
>
> So that we dont' need to do hacks like this one here?


Good idea, I will add a format argument to log_cmd() in v2 and use it


>
> Cheers,
> Quentin

Regards,

Guillaume

